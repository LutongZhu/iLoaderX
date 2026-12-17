import SwiftUI

// MARK: - Manager

/// Drives Tools › Profiles (siboot X 2.10.0's): every provisioning profile on
/// the iPhone, with the apps it covers and whether it can go
/// (`ProfileRows`), and Remove for one or for every one that can.
@MainActor
final class ProfilesManager: ObservableObject {

    /// The app's own, so Tools › Devices can clear what was read of another iPhone.
    static let shared = ProfilesManager()

    @Published private(set) var rows: [ProfileRows.Row] = []
    @Published private(set) var isWorking = false
    @Published private(set) var hasLoaded = false
    /// What a removal is doing right now, shown on its button.
    @Published private(set) var status: String?
    @Published var lastError: String?
    @Published var lastSuccess: String?

    private var engine: Engine { Engine.shared }
    private var didAutoLoad = false

    /// What went wrong or what was done, as a popup `RootView` stacks over the app.
    var popups: [ToolPopup] {
        lastError.map { [.error($0)] } ?? lastSuccess.map { [.success($0)] } ?? []
    }

    func closePopup(_ popup: ToolPopup) {
        switch popup {
        case .error: lastError = nil
        case .success: lastSuccess = nil
        }
    }

    var removable: [ProfileRows.Row] { rows.filter(\.isRemovable) }

    /// Another iPhone selected (Tools › Devices): what was read is its own no more.
    func forget() {
        rows = []
        hasLoaded = false
        didAutoLoad = false
    }

    /// Reads once when the page opens with the tunnel up, without showing errors.
    func autoLoad() {
        guard !didAutoLoad, !hasLoaded, !isWorking else { return }
        engine.refreshNetworkStatus()
        guard engine.vpnConnected else { return }
        guard !NetworkStatus.links().mobileDataOnly || MobileDataMode.shared.mayHaveOpenTunnel else { return }
        didAutoLoad = true
        load(quiet: true)
    }

    /// Ask the iPhone for its profiles and apps. `quiet` logs failures instead of showing them.
    func load(quiet: Bool = false) {
        guard !isWorking else { return }
        isWorking = true
        lastError = nil
        lastSuccess = nil
        if !quiet { engine.log("=== Profiles: reading the device ===") }
        Task {
            do {
                if quiet {
                    try await MobileDataMode.quietly { try await performLoad() }
                } else {
                    try await MobileDataMode.shared.run(.apps) { try await performLoad() }
                }
            } catch is CancellationError {
            } catch {
                let message = SideloadedAppsManager.text(for: error)
                if quiet {
                    engine.log("Profiles: not ready yet (\(message))")
                } else {
                    lastError = message
                    engine.log("⛔️ Profiles: \(message)")
                }
            }
            isWorking = false
        }
    }

    private func performLoad() async throws {
        let inventory = try await engine.sideloadedAppInventory()
        try read(inventory)
    }

    /// The list from what the iPhone said. An iPhone that lists no apps can't
    /// say which profiles they use, so nothing is offered for removal then.
    private func read(_ inventory: (apps: [[String: Any]], profiles: [Data])) throws {
        let apps = ProfileRows.apps(from: inventory.apps)
        guard !apps.isEmpty else {
            throw EngineError.message(L("The iPhone listed no apps, so iLoader X can't tell which profiles they use."))
        }
        let profiles = inventory.profiles.compactMap { data -> ProfileRows.Profile? in
            guard let plist = ProfileRows.plist(inProfile: data) else {
                engine.log("Profiles: one can't be read.")
                return nil
            }
            return ProfileRows.profile(from: plist)
        }
        rows = ProfileRows.rows(profiles: profiles, apps: apps)
        hasLoaded = true
        engine.log("Profiles: \(rows.count) on the device, \(removable.count) can go.")
    }

    /// What Sideloaded apps and My apps just read of the iPhone: the list is
    /// read again from it, so it's never older than theirs (after an
    /// install or a refresh, which leave a profile each).
    func take(_ inventory: (apps: [[String: Any]], profiles: [Data])) {
        guard !isWorking else { return }
        try? read(inventory)
    }

    /// Removes `row`'s profile.
    func remove(_ row: ProfileRows.Row) {
        remove([row.uuid])
    }

    /// Removes every profile that can go, read again first so nothing an app
    /// started using meanwhile goes.
    func removeUnneeded() {
        remove(nil)
    }

    /// `uuids` nil: every one that can go, as a fresh read says.
    private func remove(_ uuids: [String]?) {
        guard !isWorking else { return }
        guard !engine.isRunning else {
            lastError = ErrorHelp.explained(L("An install is running. Wait for it to finish, then try again."))
            return
        }
        isWorking = true
        lastError = nil
        lastSuccess = nil
        engine.log("=== Profiles: removing ===")
        Task {
            do {
                try await MobileDataMode.shared.run(.apps) {
                    var wanted = uuids
                    if wanted == nil {
                        status = L("Reading the iPhone's profiles")
                        try read(try await engine.sideloadedAppInventory())
                        wanted = removable.map(\.uuid)
                    }
                    guard let wanted, !wanted.isEmpty else {
                        lastSuccess = L("No profile to remove.")
                        return
                    }
                    let done = try await engine.removeProvisioningProfiles(wanted) { index, count in
                        status = L("Removing profile %d of %d", index, count)
                    }
                    status = L("Reading the iPhone's profiles")
                    do {
                        try read(try await engine.sideloadedAppInventory())
                    } catch {
                        rows = []
                        hasLoaded = false
                    }
                    // My apps and Sideloaded apps read the profiles too.
                    SideloadedAppsManager.shared.load(quiet: true)
                    if let failure = done.failure {
                        lastError = L("Removed %d of %d profiles: %@", done.removed, wanted.count, failure)
                    } else {
                        lastSuccess = done.removed == 1 ? L("Removed 1 profile.") : L("Removed %d profiles.", done.removed)
                    }
                }
            } catch is CancellationError {
            } catch {
                lastError = SideloadedAppsManager.text(for: error)
                engine.log("⛔️ Profiles: \(lastError ?? "")")
            }
            status = nil
            isWorking = false
        }
    }
}

// MARK: - View

/// Tools › Profiles: the iPhone's provisioning profiles, and Remove for those
/// that can go. With a free Apple ID, the profiles of apps deleted long ago
/// stay on the iPhone, one for each week's refresh.
struct ProfilesView: View {
    /// Observed so labels redraw when the language changes.
    @EnvironmentObject private var loc: Localizer
    @ObservedObject var manager: ProfilesManager

    @State private var showSettings = false
    @State private var pendingRemove: ProfileRows.Row?
    @State private var confirmingUnneeded = false

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                header.cascadeItem(0)
                loadButton.cascadeItem(1)
                explainer.cascadeItem(2)
                list
            }
            .padding(20)
            .pageColumn()
            .animation(.smooth(duration: 0.35), value: manager.rows)
            .animation(.smooth(duration: 0.3), value: manager.isWorking)
        }
        .background(AppBackground())
        .toolbar { settingsToolbarItem(isPresented: $showSettings) }
        .sheet(isPresented: $showSettings) { SettingsView() }
        .onAppear { manager.autoLoad() }
        .alert(L("Remove this profile?"),
               isPresented: Binding(get: { pendingRemove != nil }, set: { if !$0 { pendingRemove = nil } })) {
            Button(L("Remove"), role: .destructive) {
                if let row = pendingRemove { manager.remove(row) }
                pendingRemove = nil
            }
            Button(L("Cancel"), role: .cancel) { pendingRemove = nil }
        } message: {
            if let row = pendingRemove {
                Text(L("“%@” goes from the iPhone. Nothing on it opens with this profile.", row.name))
            }
        }
        .alert(L("Remove the unneeded profiles?"), isPresented: $confirmingUnneeded) {
            Button(L("Remove"), role: .destructive) { manager.removeUnneeded() }
            Button(L("Cancel"), role: .cancel) {}
        } message: {
            Text(L("The expired ones, those no app uses and those a newer one replaced go. Every app keeps the profile it opens with."))
        }
    }

    private var header: some View {
        BrandHeader(icon: "doc.badge.gearshape", image: "ProfilesLogo", title: L("Profiles")) {
            if manager.hasLoaded {
                StatusDot(text: manager.removable.isEmpty
                          ? L("None to remove")
                          : L("%d can go", manager.removable.count),
                          color: manager.removable.isEmpty ? Theme.positive : Theme.warning)
                    .transition(.opacity)
            }
        }
    }

    private var loadButton: some View {
        Button {
            manager.load()
        } label: {
            HStack(spacing: 8) {
                if manager.isWorking {
                    ProgressView()
                    Text(manager.status ?? L("Reading the iPhone's profiles"))
                } else {
                    Image(systemName: manager.hasLoaded ? "arrow.clockwise" : "list.bullet.rectangle")
                        .contentTransition(.symbolEffect(.replace))
                    Text(manager.hasLoaded ? L("Refresh") : L("Load profiles"))
                }
            }
        }
        .buttonStyle(PrimaryButtonStyle())
        .disabled(manager.isWorking)
    }

    private var explainer: some View {
        PanelCard {
            VStack(alignment: .leading, spacing: 12) {
                Text(L("Every provisioning profile on this iPhone, with the apps it covers. With a free Apple ID, the profiles of apps deleted long ago stay, one for each week's refresh, and expired ones stay too. Those can go; a wildcard profile stays while it's valid."))
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
                if manager.hasLoaded {
                    Button {
                        confirmingUnneeded = true
                    } label: {
                        HStack(spacing: 8) {
                            Image(systemName: "trash")
                            Text(L("Remove the unneeded"))
                        }
                        .font(.subheadline.weight(.medium))
                        .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(SecondaryButtonStyle(), sound: .tap)
                    .disabled(manager.isWorking || manager.removable.isEmpty)
                }
            }
        }
    }

    @ViewBuilder
    private var list: some View {
        if manager.hasLoaded && manager.rows.isEmpty && !manager.isWorking {
            PanelCard {
                VStack(spacing: 8) {
                    Image(systemName: "doc.badge.gearshape")
                        .font(.largeTitle)
                        .foregroundStyle(Theme.muted)
                    Text(L("No profiles"))
                        .font(.headline)
                    Text(L("This iPhone has no provisioning profiles."))
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 8)
            }
            .transition(.cardAppear)
        } else if !manager.rows.isEmpty {
            VStack(spacing: 12) {
                HStack {
                    Text(L("%d profile(s)", manager.rows.count))
                        .font(.subheadline.weight(.medium))
                        .foregroundStyle(.secondary)
                    Spacer()
                }
                .cascadeItem(3)
                ForEach(Array(manager.rows.enumerated()), id: \.element.id) { index, row in
                    profileRow(row).cascadeItem(4 + index)
                }
            }
        }
    }

    private func profileRow(_ row: ProfileRows.Row) -> some View {
        PanelCard {
            VStack(alignment: .leading, spacing: 10) {
                HStack(alignment: .top, spacing: 12) {
                    Image(systemName: row.isRemovable ? "doc.badge.ellipsis" : "doc.badge.gearshape")
                        .font(.title3)
                        .foregroundStyle(row.isRemovable ? Theme.warning : Theme.muted)
                    VStack(alignment: .leading, spacing: 4) {
                        Text(row.name.isEmpty ? row.appID : row.name)
                            .font(.subheadline.weight(.medium))
                        Text(row.appID)
                            .font(.caption.monospaced())
                            .foregroundStyle(.secondary)
                            .lineLimit(1)
                            .truncationMode(.middle)
                    }
                    Spacer()
                    Text(Self.label(for: row.state))
                        .font(.caption.weight(.medium))
                        .foregroundStyle(row.isRemovable ? Theme.warning : Theme.positive)
                }
                VStack(alignment: .leading, spacing: 4) {
                    if let expires = row.expires, row.state != .expired {
                        Label(L("Expires %@", expires.formatted(Date.FormatStyle(date: .abbreviated, time: .omitted)
                                                                   .locale(Localizer.locale))),
                              systemImage: "calendar")
                    }
                    if !row.apps.isEmpty {
                        Label(row.apps.joined(separator: ", "), systemImage: "app")
                    }
                }
                .font(.caption)
                .foregroundStyle(.secondary)
                if row.isRemovable {
                    Button(role: .destructive) {
                        pendingRemove = row
                    } label: {
                        HStack(spacing: 6) {
                            Image(systemName: "trash")
                            Text(L("Remove"))
                        }
                        .font(.subheadline.weight(.medium))
                        .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(SecondaryButtonStyle(), sound: .tap)
                    .disabled(manager.isWorking)
                }
            }
        }
    }

    /// What a profile's state reads as.
    static func label(for state: ProfileRows.State) -> String {
        switch state {
        case .expired:  return L("Expired")
        case .unused:   return L("Unused")
        case .replaced: return L("Replaced")
        case .wildcard: return L("Wildcard")
        case .inUse:    return L("In use")
        }
    }
}
