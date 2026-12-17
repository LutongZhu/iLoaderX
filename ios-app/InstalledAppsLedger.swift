import Foundation

// MARK: - What iLoader X installed

/// The apps iLoader X installed, by the bundle ID they have on the device
/// (isideload's `<bundle id>.<team id>`), so My apps can tell them from apps
/// other tools installed. Each read of the device forgets the ones that are
/// gone.
///
/// Kept for each iPhone (Tools › Devices): this iPhone's under the key it
/// always had, another's under that key and its UDID. With each read of an
/// iPhone's apps, what each one's profile says (its expiry) and its name are
/// noted too (`sync`), so Tools › Devices can say how long each lasts on an
/// iPhone that isn't the one in use, by what the iPhone's own profiles said
/// rather than by when iLoader X installed it: an app refreshed elsewhere
/// (SideStore, another iLoader X) lasts as its newest profile says.
enum InstalledAppsLedger {
    /// Bundle ID → when iLoader X installed it.
    private static let key = "installedApps"
    /// Bundle ID → when its profile expires, as of the last read.
    private static let expiriesKey = "installedAppExpiries"
    /// Bundle ID → its name, as of the last read.
    private static let namesKey = "installedAppNames"

    /// The iPhone in use: nil for this one.
    static var currentDevice: String? { DeviceTargets.shared.currentUDID }

    private static func scoped(_ key: String, _ device: String?) -> String {
        device.map { "\(key).\($0)" } ?? key
    }

    private static func all(_ defaults: UserDefaults, _ device: String?) -> [String: Date] {
        defaults.dictionary(forKey: scoped(key, device))?.compactMapValues { $0 as? Date } ?? [:]
    }

    /// The bundle IDs iLoader X installed on `device` (nil: this iPhone).
    static func installed(_ defaults: UserDefaults = .standard, device: String? = InstalledAppsLedger.currentDevice) -> Set<String> {
        Set(all(defaults, device).keys)
    }

    /// When iLoader X installed each app on `device`.
    static func installDates(_ defaults: UserDefaults = .standard, device: String?) -> [String: Date] {
        all(defaults, device)
    }

    /// Notes an app iLoader X has just installed. `flush` writes it out at
    /// once, for when this process is about to end (iLoader X replacing
    /// itself).
    static func record(_ bundleID: String, flush: Bool = false, defaults: UserDefaults = .standard,
                       device: String? = InstalledAppsLedger.currentDevice, now: Date = Date()) {
        var apps = all(defaults, device)
        apps[bundleID] = now
        defaults.set(apps, forKey: scoped(key, device))
        // A new install has a new profile: what the last read said of the
        // old one goes until the next read says it.
        if var expiries = defaults.dictionary(forKey: scoped(expiriesKey, device)), expiries[bundleID] != nil {
            expiries[bundleID] = nil
            defaults.set(expiries, forKey: scoped(expiriesKey, device))
        }
        if flush { defaults.synchronize() }
    }

    /// Forgets the apps that aren't among `onDevice` any more.
    static func keep(_ onDevice: Set<String>, defaults: UserDefaults = .standard, device: String? = InstalledAppsLedger.currentDevice) {
        let apps = all(defaults, device)
        let kept = apps.filter { onDevice.contains($0.key) }
        if kept.count != apps.count { defaults.set(kept, forKey: scoped(key, device)) }
        for extra in [expiriesKey, namesKey] {
            guard let noted = defaults.dictionary(forKey: scoped(extra, device)) else { continue }
            let left = noted.filter { kept[$0.key] != nil }
            if left.count != noted.count { defaults.set(left, forKey: scoped(extra, device)) }
        }
    }

    /// What the iPhone's profiles say now, for the apps iLoader X installed
    /// on it: `listed` is bundle ID → (name, the expiry of the profile that
    /// lasts longest, nil when it has none). True when it changed anything.
    @discardableResult
    static func sync(_ listed: [String: (name: String, expires: Date?)], defaults: UserDefaults = .standard,
                     device: String? = InstalledAppsLedger.currentDevice) -> Bool {
        let mine = all(defaults, device)
        var expiries = defaults.dictionary(forKey: scoped(expiriesKey, device))?.compactMapValues { $0 as? Date } ?? [:]
        var names = defaults.dictionary(forKey: scoped(namesKey, device))?.compactMapValues { $0 as? String } ?? [:]
        var changed = false
        for (bundleID, app) in listed where mine[bundleID] != nil {
            if expiries[bundleID] != app.expires {
                expiries[bundleID] = app.expires
                changed = true
            }
            if !app.name.isEmpty, names[bundleID] != app.name {
                names[bundleID] = app.name
                changed = true
            }
        }
        if changed {
            defaults.set(expiries, forKey: scoped(expiriesKey, device))
            defaults.set(names, forKey: scoped(namesKey, device))
        }
        return changed
    }

    /// One app iLoader X installed on an iPhone, for Tools › Devices.
    struct Entry: Equatable {
        let bundleID: String
        /// Its name as last read, else its bundle ID.
        let name: String
        let installed: Date
        /// Its profile's expiry as last read; nil when no read has said yet.
        let expires: Date?

        /// Whole days left, by its profile; nil when unknown.
        func daysLeft(now: Date = Date(), calendar: Calendar = .current) -> Int? {
            expires.map { DeviceTargets.daysLeft(until: $0, now: now, calendar: calendar) }
        }
    }

    /// The apps iLoader X installed on `device` (nil: this iPhone), with what
    /// the last read said of them: the soonest to expire first, unknown last.
    static func entries(_ defaults: UserDefaults = .standard, device: String?) -> [Entry] {
        let expiries = defaults.dictionary(forKey: scoped(expiriesKey, device))?.compactMapValues { $0 as? Date } ?? [:]
        let names = defaults.dictionary(forKey: scoped(namesKey, device))?.compactMapValues { $0 as? String } ?? [:]
        return all(defaults, device).map { id, installed in
            Entry(bundleID: id, name: names[id] ?? id, installed: installed, expires: expiries[id])
        }.sorted { a, b in
            switch (a.expires, b.expires) {
            case let (x?, y?) where x != y: return x < y
            case (_?, nil): return true
            case (nil, _?): return false
            default: return a.name.localizedStandardCompare(b.name) == .orderedAscending
            }
        }
    }

    /// Everything noted for `device`, gone with it from Tools › Devices.
    static func forget(device: String, defaults: UserDefaults = .standard) {
        for k in [key, expiriesKey, namesKey] { defaults.removeObject(forKey: scoped(k, device)) }
    }
}
