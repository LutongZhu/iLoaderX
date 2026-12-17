import SwiftUI
import UIKit

// MARK: - Manager

/// Drives Tools › Devices (siboot X 2.10.0's): this iPhone and the other
/// iPhones on the same Wi-Fi iLoader X is paired with, one of them selected
/// at a time (`DeviceTargets`). The Install tab, My apps, Sideloaded apps,
/// Profiles and the Tools work on the selected one; another iPhone is reached
/// at its own address over Wi-Fi, without Loopback, and found again by its
/// identifier when its address changes.
@MainActor
final class DevicesManager: ObservableObject {

    static let shared = DevicesManager()

    /// The other iPhones, in the order they were paired.
    @Published private(set) var devices: [OtherDevice] = []
    /// The selected one's UDID, nil for this iPhone.
    @Published private(set) var selectedUDID: String?
    @Published private(set) var isWorking = false
    /// What's being done, shown on its button.
    @Published private(set) var status: String?
    /// True while an iPhone may pair from its Settings.
    @Published private(set) var isPairing = false
    /// The code the pairing iPhone asks for.
    @Published private(set) var pin: String?
    /// The last look on this Wi-Fi: where each listed iPhone was found…
    @Published private(set) var foundHere: [String: DeviceTargets.Advert] = [:]
    /// …and how many iPhones there aren't paired with iLoader X.
    @Published private(set) var unpairedHere: Int?
    @Published var lastError: String?
    @Published var lastSuccess: String?

    private var engine: Engine { Engine.shared }
    private var targets: DeviceTargets { DeviceTargets.shared }
    private var askedLocalNetwork = false

    init() {
        reload()
    }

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

    var selected: OtherDevice? {
        selectedUDID.flatMap { udid in devices.first { $0.udid == udid } }
    }

    /// The list and the selection as they are on disk.
    func reload() {
        devices = targets.listed()
        selectedUDID = targets.currentUDID
    }

    /// When the page opens: the list, and the selected iPhone's apps read, so
    /// their days left are what its profiles say now (siboot X's fix for
    /// "expired" said of apps My apps gave days to).
    func appeared() {
        reload()
        SideloadedAppsManager.shared.autoLoad()
    }

    /// Asks for Local Network once: reaching another iPhone needs it, and iOS
    /// silently blocks the connection until it's granted.
    func ensureLocalNetwork() async {
        guard !askedLocalNetwork else { return }
        askedLocalNetwork = true
        engine.log("Checking Local Network permission, which reaching another iPhone needs…")
        let localNetwork = LocalNetworkAuthorization()
        if await localNetwork.request(timeout: 8) {
            engine.log("Local Network OK.")
        } else {
            engine.log("⚠️ Local Network didn't confirm. If nothing connects, turn it on in Settings › iLoader X › Local Network.")
        }
    }

    /// Nil when something else runs that this would get in the way of.
    private func busyReason() -> String? {
        if engine.isRunning { return L("An install is running. Wait for it to finish, then try again.") }
        if SideloadedAppsManager.shared.isRefreshing { return L("A refresh is running. Wait for it to finish, then try again.") }
        return nil
    }

    // MARK: Selecting

    /// Works on `udid`'s iPhone from now on, or on this one with nil.
    func select(_ udid: String?) {
        guard udid != selectedUDID else { return }
        if let reason = busyReason() {
            lastError = ErrorHelp.explained(reason)
            return
        }
        do {
            try targets.select(udid)
        } catch DeviceTargets.Failure.noPairing {
            lastError = L("iLoader X has no pairing for that iPhone any more. Pair it again with Pair another iPhone.")
            return
        } catch {
            lastError = L("That iPhone isn't in Tools › Devices any more.")
            reload()
            return
        }
        applySelection()
    }

    /// The selection taken up everywhere: the link, and what was read of the
    /// iPhone selected before.
    private func applySelection() {
        reload()
        engine.reloadDeviceTarget()
        SideloadedAppsManager.shared.forget()
        ProfilesManager.shared.forget()
    }

    // MARK: Pairing another iPhone

    /// Pair another iPhone from its Settings, and select it. With `address`
    /// (typed: a Wi-Fi that drops multicast), “Pair with iLoader X” is also
    /// announced straight to it, as siboot X pairs at an address.
    func pairAnother(at typed: String? = nil) {
        guard !isWorking, !isPairing else { return }
        if let reason = busyReason() {
            lastError = ErrorHelp.explained(reason)
            return
        }
        lastError = nil
        lastSuccess = nil
        let address = typed?.trimmingCharacters(in: .whitespacesAndNewlines)
        if let address {
            guard DeviceTargets.validIPv4(address) else {
                lastError = L("“%@” isn't an address on this Wi-Fi. It's four numbers with dots, like 192.168.1.20: on the other iPhone, Settings › Wi-Fi › ⓘ.", address)
                return
            }
            guard !NetworkStatus.isOwnAddress(address) else {
                lastError = L("%@ is this iPhone's own address. Type the other iPhone's: on it, Settings › Wi-Fi › ⓘ.", address)
                return
            }
        }
        engine.log("=== Devices: pairing another iPhone\(address.map { " at \($0)" } ?? "") ===")
        Task {
            do {
                engine.refreshNetworkStatus()
                guard engine.wifiConnected else {
                    throw EngineError.message(L("Join Wi-Fi first: the other iPhone pairs over the Wi-Fi both are on."))
                }
                await ensureLocalNetwork()
                let device = try await pairPeer(expecting: nil, at: address) { _ in }
                try targets.select(device.udid)
                applySelection()
                lastSuccess = L("Paired with %@. It's selected: the Install tab, My apps and the Tools work on it now.", device.title)
            } catch is CancellationError {
                engine.log("Devices: pairing stopped.")
            } catch {
                lastError = Self.text(for: error)
                engine.log("⛔️ Devices: \(lastError ?? "")")
            }
        }
    }

    func cancelPairing() {
        PairingController.shared.cancelPeer()
    }

    /// Has an iPhone pair from its own Settings (Settings › Privacy & Security
    /// › Developer Mode › “Pair with iLoader X (Side by Side)”), the way iOS
    /// pairs over a network, and keeps it in the list: its pairing file in its
    /// folder, the address it connected from, its name, model and identifier.
    /// `expecting` is the iPhone that has to pair (paired again by the Install
    /// tab), nil for any. `onPIN` shows the code elsewhere too.
    func pairPeer(expecting: OtherDevice?, at address: String? = nil,
                  onPIN: @escaping @MainActor (String) -> Void) async throws -> OtherDevice {
        // Where “Pair with iLoader X” is also announced straight: the address
        // typed, else the one the iPhone paired again was last at.
        let target = address ?? expecting.map(\.ip).flatMap { DeviceTargets.validIPv4($0) ? $0 : nil }
        isPairing = true
        pin = nil
        defer {
            isPairing = false
            pin = nil
        }
        try FileManager.default.createDirectory(at: targets.root, withIntermediateDirectories: true)
        let pending = targets.root.appendingPathComponent("pairing-new.plist")
        // A leftover would lend this pairing its keys and identifier.
        try? FileManager.default.removeItem(at: pending)
        engine.log("Waiting for an iPhone to pair: on it, Settings › Privacy & Security › Developer Mode › “Pair with \(PairingController.peerHostName)”, then the code shown here.")
        let paired: PairingController.PairedDevice
        do {
            // An identifier of its own: the record lives on in the other
            // iPhone, and pairing again under the same one would replace it.
            paired = try await withTaskCancellationHandler {
                try await PairingController.shared.pairPeer(outPath: pending.path,
                                                            identifier: UUID().uuidString.lowercased(),
                                                            target: target) { [weak self] code in
                    self?.pin = code
                    onPIN(code)
                }
            } onCancel: {
                Task { @MainActor in PairingController.shared.cancelPeer() }
            }
        } catch PairingController.PairingError.busy {
            throw EngineError.message(L("iLoader X is already waiting for an iPhone to pair with it, from the Install tab, the Pairing page, or Side by Side. Finish that pairing, or close and reopen iLoader X, then try again."))
        } catch let PairingController.PairingError.failed(message) {
            throw EngineError.message(L("Pairing didn't finish: %@", message))
        }
        let discard = { _ = try? FileManager.default.removeItem(atPath: paired.path) }
        // This iPhone's own Settings lists the host too.
        guard !NetworkStatus.isOwnAddress(paired.address) else {
            discard()
            throw EngineError.message(L("The iPhone that paired was this one. Pair from the other iPhone's Settings. This iPhone is paired under Tools › Pairing."))
        }
        let udid: String
        if let expecting {
            let same = paired.udid == expecting.udid
                || (!paired.identifier.isEmpty && paired.identifier == expecting.identifier)
                || (paired.udid.isEmpty && paired.identifier.isEmpty)
            guard same else {
                discard()
                throw EngineError.message(L("The iPhone that paired is %@, not %@. Pair %@ from its own Settings.",
                                            paired.deviceName, expecting.title, expecting.title))
            }
            udid = expecting.udid
        } else if DeviceTargets.validUDID(paired.udid) {
            udid = paired.udid
        } else {
            discard()
            throw EngineError.message(L("The iPhone that paired didn't say which one it is (no UDID), so iLoader X can't keep it apart. Try again."))
        }
        try targets.keepPairing(from: paired.path, for: udid)
        let now = Date()
        try targets.remember(udid) { device in
            if !paired.deviceName.isEmpty { device.name = paired.deviceName }
            if !paired.deviceModel.isEmpty { device.model = paired.deviceModel }
            if !paired.identifier.isEmpty { device.identifier = paired.identifier }
            device.pairedAt = now
        }
        if DeviceTargets.validIPv4(paired.address) {
            try? targets.noteIP(udid, ip: paired.address, how: .pairing, now: now)
        }
        engine.log("Devices: paired \(paired.deviceName) (\(paired.deviceModel), \(udid)) at \(paired.address).")
        reload()
        return targets.find(udid) ?? OtherDevice(udid: udid)
    }

    // MARK: Finding them on this Wi-Fi

    /// Looks for the listed iPhones on this Wi-Fi by their identifier, and
    /// keeps the address each has now.
    func lookAround() {
        guard !isWorking else { return }
        isWorking = true
        lastError = nil
        lastSuccess = nil
        status = L("Looking on this Wi-Fi")
        engine.log("=== Devices: looking on this Wi-Fi ===")
        Task {
            defer {
                status = nil
                isWorking = false
            }
            engine.refreshNetworkStatus()
            guard engine.wifiConnected else {
                lastError = L("Join Wi-Fi first: other iPhones are found on the Wi-Fi this one is on.")
                return
            }
            await ensureLocalNetwork()
            // The whole Wi-Fi, and each listed iPhone's last address asked
            // directly at the same time (as siboot X looks), which gets
            // through a Wi-Fi that drops multicast.
            let known = targets.listed().map(\.ip).filter(DeviceTargets.validIPv4)
            async let browsed = Task.detached { NetworkStatus.remotePairingAdverts() }.value
            async let asked = Task.detached { UnicastMDNS.remotePairingAdverts(at: known, wait: 2) }.value
            let adverts = await asked + browsed
            let sorted = DeviceTargets.sort(adverts, known: targets.listed(),
                                            ownAddresses: NetworkStatus.ownAddresses())
            var found: [String: DeviceTargets.Advert] = [:]
            for (device, advert) in sorted.known {
                found[device.udid] = advert
                if advert.ip != device.ip || advert.port != (device.port ?? DeviceConnectionPorts.rsd) {
                    try? targets.noteIP(device.udid, ip: advert.ip, how: .network, port: advert.port)
                    engine.log("Devices: \(device.title) is at \(advert.ip) now (port \(advert.port)).")
                }
            }
            foundHere = found
            unpairedHere = sorted.unknown.count
            reload()
            engine.refreshOtherDevice()
            engine.log("Devices: \(adverts.count) remote pairing service(s) here; \(found.count) of the listed iPhones, \(sorted.unknown.count) other(s).")
            let missing = devices.filter { found[$0.udid] == nil }.map(\.title)
            if devices.isEmpty {
                lastSuccess = sorted.unknown.isEmpty
                    ? L("No other iPhone here: iLoader X found none on this Wi-Fi.")
                    : L("%d iPhone(s) on this Wi-Fi. Pair one with Pair another iPhone.", sorted.unknown.count)
            } else if missing.isEmpty {
                lastSuccess = L("Every iPhone in the list is on this Wi-Fi.")
            } else {
                lastSuccess = L("Not on this Wi-Fi now: %@. An iPhone that's locked or asleep may not answer.",
                                missing.joined(separator: ", "))
            }
        }
    }

    // MARK: A typed address

    /// Keeps `typed` as `udid`'s address. It's asked directly which pairing
    /// service it has: `udid`'s own (by the identifier its pairing gave) is
    /// kept with its port; another iPhone's is refused; with no answer, the
    /// usual port is knocked at and the address kept either way.
    func setAddress(_ typed: String, for udid: String) {
        let ip = typed.trimmingCharacters(in: .whitespacesAndNewlines)
        lastError = nil
        lastSuccess = nil
        guard DeviceTargets.validIPv4(ip) else {
            lastError = L("“%@” isn't an address on this Wi-Fi. It's four numbers with dots, like 192.168.1.20: on the other iPhone, Settings › Wi-Fi › ⓘ.", ip)
            return
        }
        guard !NetworkStatus.isOwnAddress(ip) else {
            lastError = L("%@ is this iPhone's own address. Type the other iPhone's: on it, Settings › Wi-Fi › ⓘ.", ip)
            return
        }
        guard !isWorking else { return }
        isWorking = true
        status = L("Knocking at %@", ip)
        Task {
            defer {
                status = nil
                isWorking = false
            }
            await ensureLocalNetwork()
            // Asked directly which pairing service answers there (as siboot X
            // does for an address typed): whose it is, and on which port.
            let adverts = await Task.detached { UnicastMDNS.remotePairingAdverts(at: [ip]) }.value
            engine.log("Devices: \(ip) answers with \(adverts.isEmpty ? "no pairing service" : adverts.map { "\($0.identifier.isEmpty ? "?" : $0.identifier) on \($0.port)" }.joined(separator: ", ")).")
            let device = targets.find(udid)
            let name = device?.title ?? ip
            let mine = device.flatMap { DeviceTargets.advert(for: $0, in: adverts) }
            if mine == nil, let device, !device.identifier.isEmpty, !adverts.isEmpty,
               adverts.allSatisfy({ !$0.identifier.isEmpty }) {
                // Another iPhone's service answers there: not kept.
                lastError = L("The iPhone at %@ isn't %@: the pairing service there is another iPhone's. Check the address on %@: Settings › Wi-Fi › ⓘ.", ip, name, name)
                return
            }
            var answered = mine != nil
            if !answered {
                let port = DeviceConnectionPorts.rsd
                let reach = await Task.detached { NetworkStatus.probeConnect(host: ip, port: port, timeout: 3000) }.value
                engine.log("Devices: \(ip), port \(port): \(reach).")
                answered = reach.answered
            }
            do {
                try targets.noteIP(udid, ip: ip, how: .typed, port: mine?.port)
            } catch {
                lastError = Self.text(for: error)
                return
            }
            reload()
            engine.refreshOtherDevice()
            if answered {
                lastSuccess = L("%@ is at %@ now.", name, ip)
            } else {
                lastError = L("Nothing answers at %@ right now. iLoader X keeps it as %@'s address, and looks for it on this Wi-Fi when it doesn't answer.", ip, name)
            }
        }
    }

    // MARK: Forgetting

    /// Another iPhone gone from the list, with its pairing and what iLoader X
    /// noted of its apps. This iPhone is selected again if it was the one.
    func forget(_ udid: String) {
        if let reason = busyReason() {
            lastError = ErrorHelp.explained(reason)
            return
        }
        let wasSelected = udid == selectedUDID
        let name = devices.first { $0.udid == udid }?.title ?? udid
        targets.forget(udid)
        InstalledAppsLedger.forget(device: udid)
        foundHere[udid] = nil
        if wasSelected {
            applySelection()
        } else {
            reload()
        }
        engine.log("Devices: forgot \(name).")
        lastSuccess = L("%@ is forgotten. Its own copy of the pairing stays on it until it's removed there: Settings › Privacy & Security › Developer Mode.", name)
    }

    static func text(for error: Error) -> String {
        SideloadedAppsManager.text(for: error)
    }
}

// MARK: - View

/// Tools › Devices: This iPhone and Other devices, each with the apps iLoader
/// X installed on it and the days they have left; one of them selected.
struct DevicesView: View {
    /// Observed so labels redraw when the language changes.
    @EnvironmentObject private var loc: Localizer
    @ObservedObject var manager: DevicesManager
    /// Observed so the days left redraw once the selected iPhone's apps are read.
    @ObservedObject private var apps = SideloadedAppsManager.shared
    @Environment(Engine.self) private var engine

    @State private var showSettings = false
    @State private var addressFor: OtherDevice?
    @State private var typedAddress = ""
    @State private var forgetting: OtherDevice?
    @State private var pairingAtAddress = false
    @State private var pairAddress = ""

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                header.cascadeItem(0)
                explainer.cascadeItem(1)
                if manager.isPairing {
                    pairingCard.transition(.cardAppear)
                }
                thisIPhoneCard.cascadeItem(2)
                othersSection
                actions.cascadeItem(4 + manager.devices.count)
            }
            .padding(20)
            .pageColumn()
            .animation(.smooth(duration: 0.35), value: manager.devices)
            .animation(.smooth(duration: 0.3), value: manager.selectedUDID)
            .animation(.smooth(duration: 0.3), value: manager.isPairing)
            .animation(.smooth(duration: 0.3), value: manager.isWorking)
        }
        .background(AppBackground())
        .toolbar { settingsToolbarItem(isPresented: $showSettings) }
        .sheet(isPresented: $showSettings) { SettingsView() }
        .onAppear { manager.appeared() }
        .alert(L("Its address"),
               isPresented: Binding(get: { addressFor != nil }, set: { if !$0 { addressFor = nil } })) {
            TextField("192.168.1.20", text: $typedAddress)
                .keyboardType(.decimalPad)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
            Button(L("Save")) {
                if let device = addressFor { manager.setAddress(typedAddress, for: device.udid) }
                addressFor = nil
            }
            Button(L("Cancel"), role: .cancel) { addressFor = nil }
        } message: {
            if let device = addressFor {
                Text(L("Where iLoader X reaches %@ on this Wi-Fi. It's in Settings › Wi-Fi › ⓘ on it. iLoader X finds it again by itself when it changes, while both are on the same Wi-Fi.", device.title))
            }
        }
        .alert(L("Pair at an address"), isPresented: $pairingAtAddress) {
            TextField("192.168.1.20", text: $pairAddress)
                .keyboardType(.decimalPad)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
            Button(L("Pair")) { manager.pairAnother(at: pairAddress) }
            Button(L("Cancel"), role: .cancel) {}
        } message: {
            Text(L("The other iPhone's address on this Wi-Fi, in Settings › Wi-Fi › ⓘ on it. iLoader X shows itself in that iPhone's Settings › Privacy & Security › Developer Mode by sending to the address directly, for a Wi-Fi where it isn't found by itself."))
        }
        .alert(L("Forget this iPhone?"),
               isPresented: Binding(get: { forgetting != nil }, set: { if !$0 { forgetting = nil } })) {
            Button(L("Forget"), role: .destructive) {
                if let device = forgetting { manager.forget(device.udid) }
                forgetting = nil
            }
            Button(L("Cancel"), role: .cancel) { forgetting = nil }
        } message: {
            if let device = forgetting {
                Text(L("%@'s pairing and the list of apps iLoader X installed on it go. The apps stay on it.", device.title))
            }
        }
    }

    // MARK: Header

    private var header: some View {
        BrandHeader(icon: "iphone.gen3.radiowaves.left.and.right", image: "DevicesLogo", title: L("Devices")) {
            StatusDot(text: manager.selected.map { L("On %@", $0.title) } ?? L("On this iPhone"),
                      color: manager.selected == nil ? Theme.positive : Theme.accent)
                .transition(.opacity)
        }
    }

    private var explainer: some View {
        PanelCard {
            Text(L("One iLoader X, several iPhones. The selected one is where the Install tab, My apps, Sideloaded apps, Profiles and the Tools work. Another iPhone is reached over the Wi-Fi both are on, without Loopback: pair it once from its Settings, and iLoader X finds it again when its address changes."))
                .font(.footnote)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
    }

    // MARK: Pairing

    private var pairingCard: some View {
        PanelCard {
            VStack(alignment: .leading, spacing: 14) {
                sectionTitle(L("Pair another iPhone"), systemImage: "iphone.gen3.radiowaves.left.and.right")
                NumberedSteps(steps: Guides.pairingOther(L("the other iPhone")).steps)
                if let pin = manager.pin {
                    VStack(spacing: 4) {
                        Text(L("Code"))
                            .font(.caption.weight(.medium))
                            .foregroundStyle(.secondary)
                        Text(pin)
                            .font(.system(size: 40, weight: .semibold, design: .rounded).monospacedDigit())
                            .textSelection(.enabled)
                    }
                    .frame(maxWidth: .infinity)
                    .transition(.opacity)
                } else {
                    HStack(spacing: 8) {
                        ProgressView()
                        Text(L("Waiting for the other iPhone"))
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                }
                Button(role: .cancel) {
                    manager.cancelPairing()
                } label: {
                    Text(L("Cancel"))
                        .font(.subheadline.weight(.medium))
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(SecondaryButtonStyle(), sound: .tap)
            }
            .animation(.smooth(duration: 0.3), value: manager.pin)
        }
    }

    // MARK: This iPhone

    private var thisIPhoneCard: some View {
        let selected = manager.selectedUDID == nil
        return PanelCard {
            VStack(alignment: .leading, spacing: 12) {
                deviceTitle(L("This iPhone"), symbol: "iphone", selected: selected)
                DeviceDetailsRows(rows: thisIPhoneRows)
                appsList(device: nil, selected: selected)
                if !selected {
                    selectButton { manager.select(nil) }
                }
            }
        }
    }

    /// What lockdown said of this iPhone at the last connection; until then,
    /// what it says of itself (siboot X's fallback to the live values).
    private var thisIPhoneRows: [(String, String)] {
        let saved = engine.deviceDetails
        let dash = "—"
        let udid = saved?.udid ?? PairingFileKind.of(path: PairingController.pairingFilePath()).udid
        return [
            (L("Name"), saved?.name ?? UIDevice.current.name),
            (L("Model"), saved?.model ?? DeviceDetails.localModel ?? dash),
            ("iOS", saved?.ios ?? UIDevice.current.systemVersion),
            ("UDID", udid ?? dash),
        ]
    }

    // MARK: Other devices

    @ViewBuilder
    private var othersSection: some View {
        VStack(spacing: 12) {
            HStack {
                Text(L("Other devices"))
                    .font(.subheadline.weight(.medium))
                    .foregroundStyle(.secondary)
                Spacer()
            }
            .cascadeItem(3)
            if manager.devices.isEmpty {
                PanelCard {
                    VStack(spacing: 8) {
                        Image(systemName: "iphone.gen3.radiowaves.left.and.right")
                            .font(.largeTitle)
                            .foregroundStyle(Theme.muted)
                        Text(L("No other iPhone yet"))
                            .font(.headline)
                        Text(L("Pair another iPhone on this Wi-Fi to install on it from here."))
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.center)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 8)
                }
                .transition(.cardAppear)
            } else {
                ForEach(Array(manager.devices.enumerated()), id: \.element.id) { index, device in
                    otherCard(device).cascadeItem(4 + index)
                }
            }
        }
    }

    private func otherCard(_ device: OtherDevice) -> some View {
        let selected = manager.selectedUDID == device.udid
        let paired = DeviceTargets.shared.hasPairing(device.udid)
        return PanelCard {
            VStack(alignment: .leading, spacing: 12) {
                deviceTitle(device.title, symbol: "iphone.gen3", selected: selected)
                DeviceDetailsRows(rows: rows(for: device))
                if !paired {
                    Label(L("Its pairing is gone: the next install pairs it again from its Settings."),
                          systemImage: "exclamationmark.triangle")
                        .font(.caption)
                        .foregroundStyle(Theme.warning)
                        .fixedSize(horizontal: false, vertical: true)
                }
                if let found = manager.foundHere[device.udid] {
                    Label(L("Found on this Wi-Fi at %@", found.ip), systemImage: "wifi")
                        .font(.caption)
                        .foregroundStyle(Theme.positive)
                }
                appsList(device: device.udid, selected: selected)
                HStack(spacing: 10) {
                    if !selected {
                        selectButton { manager.select(device.udid) }
                            .disabled(!paired)
                    }
                    Button {
                        typedAddress = device.ip
                        addressFor = device
                    } label: {
                        Label(L("Address"), systemImage: "number")
                            .font(.subheadline.weight(.medium))
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(SecondaryButtonStyle(), sound: .tap)
                    .disabled(manager.isWorking)
                    Button(role: .destructive) {
                        forgetting = device
                    } label: {
                        Label(L("Forget"), systemImage: "trash")
                            .font(.subheadline.weight(.medium))
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(SecondaryButtonStyle(tint: Theme.negative), sound: .tap)
                }
            }
        }
    }

    private func rows(for device: OtherDevice) -> [(String, String)] {
        let dash = "—"
        var rows: [(String, String)] = [
            (L("Model"), device.model.isEmpty ? dash : device.model),
            ("iOS", device.ios.isEmpty ? dash : device.ios),
            ("UDID", device.udid),
        ]
        var address = device.ip.isEmpty ? L("Not known yet") : device.ip
        if let port = device.port { address += ":\(port)" }
        if let how = device.how {
            address += " · " + Self.label(for: how)
        }
        rows.append((L("Address"), address))
        if let seen = device.seen {
            rows.append((L("Last reached"), Self.relative(seen)))
        }
        return rows
    }

    // MARK: Pieces

    private func deviceTitle(_ title: String, symbol: String, selected: Bool) -> some View {
        HStack(spacing: 10) {
            Image(systemName: symbol)
                .font(.title3)
                .foregroundStyle(selected ? Theme.accent : Theme.muted)
            Text(title)
                .font(.headline)
                .lineLimit(1)
            Spacer()
            if selected {
                Label(L("Selected"), systemImage: "checkmark.circle.fill")
                    .font(.caption.weight(.medium))
                    .foregroundStyle(Theme.accent)
            }
        }
    }

    private func selectButton(_ action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Label(L("Select"), systemImage: "checkmark.circle")
                .font(.subheadline.weight(.medium))
                .frame(maxWidth: .infinity)
        }
        .buttonStyle(SecondaryButtonStyle(), sound: .tap)
        .disabled(engine.isRunning || manager.isPairing)
    }

    /// The apps iLoader X installed on that iPhone, with the days their
    /// profiles leave, as the last read of it said.
    @ViewBuilder
    private func appsList(device: String?, selected: Bool) -> some View {
        let entries = InstalledAppsLedger.entries(device: device)
        VStack(alignment: .leading, spacing: 6) {
            Text(entries.isEmpty ? L("No app installed by iLoader X") : L("Installed by iLoader X"))
                .font(.caption.weight(.medium))
                .foregroundStyle(.secondary)
            ForEach(entries, id: \.bundleID) { entry in
                HStack(spacing: 8) {
                    Image(systemName: "app")
                        .foregroundStyle(Theme.muted)
                    Text(entry.name)
                        .font(.caption)
                        .lineLimit(1)
                    Spacer()
                    let left = Self.daysLeft(entry)
                    Text(left.text)
                        .font(.caption.weight(.medium))
                        .foregroundStyle(left.color)
                }
            }
            if selected, apps.isWorking {
                HStack(spacing: 6) {
                    ProgressView().controlSize(.small)
                    Text(L("Reading its apps"))
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var actions: some View {
        VStack(spacing: 12) {
            Button {
                manager.pairAnother()
            } label: {
                HStack(spacing: 8) {
                    Image(systemName: "plus.circle")
                    Text(L("Pair another iPhone"))
                }
            }
            .buttonStyle(PrimaryButtonStyle())
            .disabled(manager.isPairing || manager.isWorking || engine.isRunning)
            Button {
                pairAddress = ""
                pairingAtAddress = true
            } label: {
                HStack(spacing: 8) {
                    Image(systemName: "number")
                    Text(L("Pair at an address"))
                }
                .font(.subheadline.weight(.medium))
                .frame(maxWidth: .infinity)
            }
            .buttonStyle(SecondaryButtonStyle(), sound: .tap)
            .disabled(manager.isPairing || manager.isWorking || engine.isRunning)
            Button {
                manager.lookAround()
            } label: {
                HStack(spacing: 8) {
                    if manager.isWorking {
                        ProgressView().controlSize(.small)
                        Text(manager.status ?? L("Looking on this Wi-Fi"))
                    } else {
                        Image(systemName: "dot.radiowaves.left.and.right")
                        Text(L("Look on this Wi-Fi"))
                    }
                }
                .font(.subheadline.weight(.medium))
                .frame(maxWidth: .infinity)
            }
            .buttonStyle(SecondaryButtonStyle(), sound: .tap)
            .disabled(manager.isWorking || manager.isPairing)
            if let unpaired = manager.unpairedHere, unpaired > 0 {
                Text(L("%d iPhone(s) on this Wi-Fi aren't paired with iLoader X.", unpaired))
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
    }

    private func sectionTitle(_ title: String, systemImage: String) -> some View {
        Label(title, systemImage: systemImage)
            .font(.headline)
    }

    // MARK: Words

    static func label(for how: OtherDevice.How) -> String {
        switch how {
        case .pairing: return L("from pairing")
        case .network: return L("found on the network")
        case .typed:   return L("typed")
        }
    }

    static func relative(_ date: Date) -> String {
        let formatter = RelativeDateTimeFormatter()
        formatter.locale = Localizer.locale
        formatter.unitsStyle = .full
        return formatter.localizedString(for: date, relativeTo: Date())
    }

    /// An app's days left, as its profile said at the last read.
    static func daysLeft(_ entry: InstalledAppsLedger.Entry) -> (text: String, color: Color) {
        guard let days = entry.daysLeft() else { return (L("Not read yet"), Theme.muted) }
        if days < 0 || (entry.expires.map { $0 <= Date() } ?? false) { return (L("Expired"), Theme.negative) }
        if days == 0 { return (L("Expires today"), Theme.negative) }
        if days == 1 { return (L("1 day left"), Theme.warning) }
        return (L("%d days left", days), days <= 2 ? Theme.warning : Theme.positive)
    }
}
