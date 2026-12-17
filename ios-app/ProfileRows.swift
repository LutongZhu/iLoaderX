import Foundation

/// Tools › Profiles' list, worked out from what the device holds: every
/// provisioning profile (misagent) against every app installed on it
/// (installation_proxy). Foundation only, so it's tested without a device.
///
/// As siboot X 2.10.0 has it (`profile_rows`): a free Apple ID leaves a profile
/// behind for each app deleted on the Home Screen and for each week's refresh,
/// and expired ones stay too. Those can go; the rest can't.
enum ProfileRows {

    /// Where a profile stands.
    enum State: String, Equatable {
        /// It has ended: it lets nothing open.
        case expired
        /// No app on the device uses it (the app was deleted).
        case unused
        /// Another profile for the same App ID ends later and lists every
        /// certificate this one lists, so the app opens without this one.
        case replaced
        /// A wildcard profile still valid: kept, it may cover apps later.
        case wildcard
        /// An app opens with it.
        case inUse

        /// The ones Remove the unneeded takes away.
        var isRemovable: Bool { self == .expired || self == .unused || self == .replaced }
    }

    /// One profile, as the device has it.
    struct Profile: Equatable {
        let uuid: String
        /// The profile's `Name` (Apple's name for its App ID).
        let name: String
        /// The full `TEAMID.bundle.id` from its entitlements; may end in `*`.
        let applicationIdentifier: String
        /// The first of its `TeamIdentifier`s, when it has any.
        let team: String
        let expires: Date?
        let created: Date?
        /// Its `DeveloperCertificates`: who may sign with it.
        let certificates: Set<Data>
    }

    /// One app installed on the device.
    struct App: Equatable {
        let bundleID: String
        let name: String
        /// Its signed `application-identifier`, when it has one.
        let applicationIdentifier: String
    }

    /// One row of the list.
    struct Row: Identifiable, Equatable {
        let uuid: String
        let name: String
        /// The App ID without the team: `com.example.app`, or a wildcard.
        let appID: String
        let team: String
        let expires: Date?
        let created: Date?
        /// The apps it covers, by their Home Screen names, each once.
        let apps: [String]
        let state: State

        var id: String { uuid }
        var isRemovable: Bool { state.isRemovable }
    }

    /// Every profile with a UUID as a row: removable ones first, then by the
    /// day they end, their name and UUID. A profile covers an app when its
    /// application-identifier is the app's or one of its extensions' (an
    /// extension's identifier starts with its app's), names the app or one of
    /// its extensions, or is a wildcard the app's bundle identifier starts with.
    static func rows(profiles: [Profile], apps: [App], now: Date = Date()) -> [Row] {
        let kept = profiles.filter { !$0.uuid.isEmpty }
        var out: [Row] = []
        for profile in kept {
            let appID = appID(of: profile)
            let users = apps.filter { covers(profile, appID: appID, app: $0) }
            let state: State
            // One without an end date is read as ended, as siboot X reads it.
            if (profile.expires ?? .distantPast) <= now {
                state = .expired
            } else if appID.hasSuffix("*") {
                state = .wildcard
            } else if users.isEmpty {
                state = .unused
            } else if kept.contains(where: { other in
                other.uuid != profile.uuid
                    && other.applicationIdentifier == profile.applicationIdentifier
                    && (other.expires.map { $0 > now } ?? false)
                    && profile.certificates.isSubset(of: other.certificates)
                    && isNewer(other, than: profile)
            }) {
                state = .replaced
            } else {
                state = .inUse
            }
            var names: [String] = []
            for app in users where !names.contains(app.name) { names.append(app.name) }
            out.append(Row(uuid: profile.uuid, name: profile.name, appID: appID, team: profile.team,
                           expires: profile.expires, created: profile.created, apps: names, state: state))
        }
        return out.sorted { a, b in
            if a.isRemovable != b.isRemovable { return a.isRemovable }
            let ae = a.expires ?? .distantPast, be = b.expires ?? .distantPast
            if ae != be { return ae < be }
            if a.name != b.name { return a.name < b.name }
            return a.uuid < b.uuid
        }
    }

    /// The App ID without its team: what follows `TEAMID.`, or what follows
    /// the first dot when the team isn't known.
    static func appID(of profile: Profile) -> String {
        let full = profile.applicationIdentifier
        if !profile.team.isEmpty, full.hasPrefix(profile.team + ".") {
            return String(full.dropFirst(profile.team.count + 1))
        }
        guard let dot = full.firstIndex(of: ".") else { return full }
        return String(full[full.index(after: dot)...])
    }

    private static func covers(_ profile: Profile, appID: String, app: App) -> Bool {
        let full = profile.applicationIdentifier
        guard !full.isEmpty else { return false }
        let signed = app.applicationIdentifier
        if !signed.isEmpty, full == signed || full.hasPrefix(signed + ".") { return true }
        guard !app.bundleID.isEmpty else { return false }
        if appID.hasSuffix("*") { return app.bundleID.hasPrefix(String(appID.dropLast())) }
        return appID == app.bundleID || appID.hasPrefix(app.bundleID + ".")
    }

    /// Ends later, or ends together and was made later; the UUID breaks a tie.
    private static func isNewer(_ a: Profile, than b: Profile) -> Bool {
        let ae = a.expires ?? .distantPast, be = b.expires ?? .distantPast
        if ae != be { return ae > be }
        let ac = a.created ?? .distantPast, bc = b.created ?? .distantPast
        if ac != bc { return ac > bc }
        return a.uuid > b.uuid
    }

    /// The apps installation_proxy listed, every one of them (App Store and
    /// TestFlight apps included, so a TestFlight app's profile counts as used).
    static func apps(from plists: [[String: Any]]) -> [App] {
        plists.compactMap { plist in
            guard let bundleID = plist["CFBundleIdentifier"] as? String, !bundleID.isEmpty else { return nil }
            let display = plist["CFBundleDisplayName"] as? String
            let bundleName = plist["CFBundleName"] as? String
            let name = display?.isEmpty == false ? display! : (bundleName?.isEmpty == false ? bundleName! : bundleID)
            let entitlements = plist["Entitlements"] as? [String: Any]
            return App(bundleID: bundleID, name: name,
                       applicationIdentifier: entitlements?["application-identifier"] as? String ?? "")
        }
    }

    /// A profile's plist, as found inside the CMS blob misagent returns.
    static func profile(from plist: [String: Any]) -> Profile? {
        guard let uuid = plist["UUID"] as? String, !uuid.isEmpty else { return nil }
        let entitlements = plist["Entitlements"] as? [String: Any] ?? [:]
        let teams = plist["TeamIdentifier"] as? [String] ?? []
        let certificates = (plist["DeveloperCertificates"] as? [Data]) ?? []
        return Profile(uuid: uuid, name: plist["Name"] as? String ?? "",
                       applicationIdentifier: entitlements["application-identifier"] as? String ?? "",
                       team: teams.first ?? "", expires: plist["ExpirationDate"] as? Date,
                       created: plist["CreationDate"] as? Date, certificates: Set(certificates))
    }

    /// The plist inside a `.mobileprovision` blob: XML between `<?xml` and
    /// `</plist>`, or everything from `bplist00` on (as `ProvisioningProfile`).
    static func plist(inProfile data: Data) -> [String: Any]? {
        let payload: Data
        if let start = data.range(of: Data("<?xml".utf8)),
           let end = data.range(of: Data("</plist>".utf8), options: [], in: start.lowerBound..<data.endIndex) {
            payload = data[start.lowerBound..<end.upperBound]
        } else if let start = data.range(of: Data("bplist00".utf8)) {
            payload = data[start.lowerBound..<data.endIndex]
        } else {
            return nil
        }
        return (try? PropertyListSerialization.propertyList(from: payload, format: nil)) as? [String: Any]
    }
}
