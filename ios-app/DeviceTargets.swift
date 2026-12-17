import Foundation

// MARK: - Tools › Devices: the iPhones iLoader X works on
//
// This iPhone, through the loopback as always, and other iPhones on the same
// Wi-Fi, each reached at its own address the way a Mac reaches a paired iPhone
// over Wi-Fi (as siboot X 2.10.0 does).
//
// One of them is selected at a time (`currentUDID`): the Install tab, My apps,
// Sideloaded apps and the Tools work on it. What belongs to an iPhone is kept
// apart for each one: its pairing file (`pairingURL`), the port its pairing
// service answered on and the apps iLoader X installed on it
// (`InstalledAppsLedger`). This iPhone's stay where they always were, so
// nothing moves for whoever never pairs another one; another iPhone's are in
// Devices/<UDID>/. What isn't an iPhone's (the Apple ID, the team, the
// certificate, the downloads, the sources) is shared.
//
// The list (Devices/devices.json) has, for each other iPhone, what pairing and
// the connection told: its name, model, iOS, UDID, its RemotePairing
// identifier (what its `_remotepairing._tcp` service publishes, how it's
// recognized on the network: `RemotePairingBrowser`) and the last address it
// answered at, with when and how that address was learned (pairing, the
// network, or typed).
//
// Foundation only, so it's tested without a device.

/// Another iPhone in Tools › Devices.
struct OtherDevice: Codable, Equatable, Identifiable {
    /// How its address was learned.
    enum How: String, Codable, CaseIterable {
        /// It connected from there to pair.
        case pairing
        /// Its `_remotepairing._tcp` service resolved there.
        case network
        /// Typed in Tools › Devices.
        case typed
    }

    var udid: String
    var name: String = ""
    /// Its model identifier, e.g. "iPhone16,2".
    var model: String = ""
    var ios: String = ""
    /// Its RemotePairing identifier, "" when pairing didn't tell it.
    var identifier: String = ""
    /// The last LAN IPv4 address it answered at, "" when none is known.
    var ip: String = ""
    /// The port its remote pairing service answered on, nil for the usual
    /// 49152. It goes with an address that changes.
    var port: UInt16?
    /// When `ip` was learned, and how.
    var ipAt: Date?
    var how: How?
    /// When a connection last reached it.
    var seen: Date?
    var pairedAt: Date?

    var id: String { udid }

    init(udid: String) { self.udid = udid }

    // Each field read on its own, so a damaged or older list loses only what
    // it can't read.
    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        udid = try c.decode(String.self, forKey: .udid)
        name = (try? c.decodeIfPresent(String.self, forKey: .name)) ?? ""
        model = (try? c.decodeIfPresent(String.self, forKey: .model)) ?? ""
        ios = (try? c.decodeIfPresent(String.self, forKey: .ios)) ?? ""
        identifier = (try? c.decodeIfPresent(String.self, forKey: .identifier)) ?? ""
        let ip = (try? c.decodeIfPresent(String.self, forKey: .ip)) ?? ""
        self.ip = DeviceTargets.validIPv4(ip) ? ip : ""
        port = (try? c.decodeIfPresent(UInt16.self, forKey: .port)).flatMap { $0 == 0 ? nil : $0 }
        ipAt = try? c.decodeIfPresent(Date.self, forKey: .ipAt)
        how = try? c.decodeIfPresent(How.self, forKey: .how)
        seen = try? c.decodeIfPresent(Date.self, forKey: .seen)
        pairedAt = try? c.decodeIfPresent(Date.self, forKey: .pairedAt)
    }

    /// Its iOS major version, e.g. 26 for "26.4.1"; nil while it isn't known.
    var osMajorVersion: Int? {
        ios.split(separator: ".").first.flatMap { Int($0) }
    }

    /// Its name, else its model, else its UDID's start.
    var title: String {
        if !name.isEmpty { return name }
        if !model.isEmpty { return model }
        return String(udid.prefix(8))
    }
}

/// The other iPhones' list and the selection. `shared` keeps them in the
/// app's private folder and the selection in `UserDefaults.standard`; tests
/// make their own.
final class DeviceTargets {

    enum Failure: LocalizedError, Equatable {
        case notAUDID(String)
        case notAnAddress(String)
        case noPairing
        case unknown

        var errorDescription: String? {
            switch self {
            case let .notAUDID(udid): return "not a UDID: \(udid)"
            case let .notAnAddress(ip): return "not a LAN IPv4 address: \(ip)"
            case .noPairing: return "iLoader X has no pairing for that iPhone."
            case .unknown: return "That iPhone isn't in Tools › Devices."
            }
        }
    }

    /// The folder `shared` keeps the list and each iPhone's files in.
    static var defaultRoot: URL {
        let base = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask).first
            ?? FileManager.default.temporaryDirectory
        return base.appendingPathComponent("Devices", isDirectory: true)
    }

    static let shared = DeviceTargets(root: DeviceTargets.defaultRoot, defaults: .standard)

    /// The selected iPhone's UDID, under this key; none for this iPhone.
    static let selectionKey = "deviceTarget"
    static let registryName = "devices.json"
    static let pairingName = "pairing.plist"

    let root: URL
    let defaults: UserDefaults
    private let lock = NSLock()

    init(root: URL, defaults: UserDefaults) {
        self.root = root
        self.defaults = defaults
    }

    // MARK: Checks

    /// A UDID as iOS writes them (40 hex digits, or 8-16 with a dash), and
    /// nothing that could step out of its folder.
    static func validUDID(_ udid: String) -> Bool {
        guard (1...64).contains(udid.count), let first = udid.unicodeScalars.first,
              CharacterSet.alphanumerics.contains(first) else { return false }
        return udid.unicodeScalars.allSatisfy {
            ($0.isASCII && CharacterSet.alphanumerics.contains($0)) || $0 == "-"
        }
    }

    /// A LAN IPv4 address another iPhone can have: four decimal numbers, none
    /// past 255, without leading zeros; not 0.x, the loopback (127.x),
    /// multicast or the reserved range (224 and up).
    static func validIPv4(_ ip: String) -> Bool {
        let parts = ip.split(separator: ".", omittingEmptySubsequences: false)
        guard parts.count == 4 else { return false }
        var numbers: [Int] = []
        for part in parts {
            guard (1...3).contains(part.count), part.allSatisfy({ $0 >= "0" && $0 <= "9" }),
                  part.count == 1 || part.first != "0", let n = Int(part), n <= 255 else { return false }
            numbers.append(n)
        }
        return numbers[0] != 0 && numbers[0] != 127 && numbers[0] < 224
    }

    // MARK: Where things are

    func folder(_ udid: String) -> URL {
        root.appendingPathComponent(udid, isDirectory: true)
    }

    /// Another iPhone's pairing file.
    func pairingURL(_ udid: String) -> URL {
        folder(udid).appendingPathComponent(Self.pairingName)
    }

    func hasPairing(_ udid: String) -> Bool {
        guard Self.validUDID(udid) else { return false }
        let size = (try? FileManager.default.attributesOfItem(atPath: pairingURL(udid).path)[.size] as? Int) ?? 0
        return size > 0
    }

    private var registryURL: URL { root.appendingPathComponent(Self.registryName) }

    // MARK: The list

    /// The other iPhones, in the order they were paired.
    func listed() -> [OtherDevice] {
        lock.lock()
        defer { lock.unlock() }
        return read()
    }

    func find(_ udid: String) -> OtherDevice? {
        listed().first { $0.udid == udid }
    }

    /// Unlocked.
    private func read() -> [OtherDevice] {
        guard let data = try? Data(contentsOf: registryURL),
              let raw = try? JSONSerialization.jsonObject(with: data) as? [Any] else { return [] }
        var out: [OtherDevice] = []
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .secondsSince1970
        for item in raw {
            // Only an object: anything else traps in JSONSerialization.
            guard item is [String: Any], JSONSerialization.isValidJSONObject(item),
                  let one = try? JSONSerialization.data(withJSONObject: item),
                  let device = try? decoder.decode(OtherDevice.self, from: one),
                  Self.validUDID(device.udid), !out.contains(where: { $0.udid == device.udid }) else { continue }
            out.append(device)
        }
        return out
    }

    /// Unlocked.
    private func write(_ devices: [OtherDevice]) throws {
        try FileManager.default.createDirectory(at: root, withIntermediateDirectories: true)
        let encoder = JSONEncoder()
        encoder.dateEncodingStrategy = .secondsSince1970
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
        try encoder.encode(devices).write(to: registryURL, options: [.atomic, .completeFileProtectionUntilFirstUserAuthentication])
    }

    // MARK: The selection

    /// The selected iPhone's UDID, or nil for this one. One no longer in the
    /// list (forgotten) leaves this iPhone selected. One whose pairing file is
    /// gone (the iPhone refused it, an install dropped it) stays selected, so
    /// what comes next pairs it again rather than working on this iPhone.
    var currentUDID: String? {
        guard let udid = defaults.string(forKey: Self.selectionKey), Self.validUDID(udid),
              find(udid) != nil else { return nil }
        return udid
    }

    /// The selected other iPhone, nil for this one.
    var selected: OtherDevice? {
        guard let udid = defaults.string(forKey: Self.selectionKey), Self.validUDID(udid) else { return nil }
        return find(udid)
    }

    /// Selects another iPhone by its UDID, or this one with nil.
    func select(_ udid: String?) throws {
        guard let udid else {
            defaults.removeObject(forKey: Self.selectionKey)
            return
        }
        guard Self.validUDID(udid), find(udid) != nil else { throw Failure.unknown }
        guard hasPairing(udid) else { throw Failure.noPairing }
        defaults.set(udid, forKey: Self.selectionKey)
    }

    // MARK: Changes

    /// Notes what's known of another iPhone (pairing, the connection, the
    /// network); it's added to the list the first time.
    @discardableResult
    func remember(_ udid: String, _ change: (inout OtherDevice) -> Void) throws -> OtherDevice {
        guard Self.validUDID(udid) else { throw Failure.notAUDID(udid) }
        lock.lock()
        defer { lock.unlock() }
        var devices = read()
        var device = devices.first { $0.udid == udid } ?? OtherDevice(udid: udid)
        change(&device)
        device.udid = udid
        if !device.ip.isEmpty, !Self.validIPv4(device.ip) { throw Failure.notAnAddress(device.ip) }
        if let i = devices.firstIndex(where: { $0.udid == udid }) {
            devices[i] = device
        } else {
            devices.append(device)
        }
        try write(devices)
        return device
    }

    /// Another iPhone's address, as `how` learned it; its saved port goes with
    /// an address that changed (iOS may give its pairing service another),
    /// unless `port` gives the new one.
    func noteIP(_ udid: String, ip: String, how: OtherDevice.How, port: UInt16? = nil, now: Date = Date()) throws {
        guard Self.validIPv4(ip) else { throw Failure.notAnAddress(ip) }
        guard find(udid) != nil else { return }
        try remember(udid) { device in
            if device.ip != ip { device.port = nil }
            if let port { device.port = port == DeviceConnectionPorts.rsd ? nil : port }
            device.ip = ip
            device.ipAt = now
            device.how = how
        }
    }

    /// Puts a pairing file made for `udid` in its folder, moving it from
    /// `path`.
    func keepPairing(from path: String, for udid: String) throws {
        guard Self.validUDID(udid) else { throw Failure.notAUDID(udid) }
        let fm = FileManager.default
        try fm.createDirectory(at: folder(udid), withIntermediateDirectories: true)
        let destination = pairingURL(udid)
        if destination.path == path { return }
        try? fm.removeItem(at: destination)
        try fm.moveItem(atPath: path, toPath: destination.path)
    }

    /// Another iPhone gone from the list, with its files; this iPhone is
    /// selected again when it was the selected one.
    @discardableResult
    func forget(_ udid: String) -> Bool {
        lock.lock()
        var devices = read()
        guard devices.contains(where: { $0.udid == udid }) else {
            lock.unlock()
            return false
        }
        devices.removeAll { $0.udid == udid }
        try? write(devices)
        lock.unlock()
        if defaults.string(forKey: Self.selectionKey) == udid {
            defaults.removeObject(forKey: Self.selectionKey)
        }
        if Self.validUDID(udid) { try? FileManager.default.removeItem(at: folder(udid)) }
        return true
    }

    // MARK: Finding one on the network

    /// One `_remotepairing._tcp` service seen on this Wi-Fi.
    struct Advert: Equatable {
        /// What its TXT record publishes as `identifier`.
        let identifier: String
        let ip: String
        let port: UInt16
    }

    /// The advert that is `device`'s: the one publishing its identifier.
    /// Nil when it has none, or no advert has it.
    static func advert(for device: OtherDevice, in adverts: [Advert]) -> Advert? {
        guard !device.identifier.isEmpty else { return nil }
        return adverts.first { $0.identifier == device.identifier }
    }

    /// What a look on this Wi-Fi found, for Tools › Devices: the adverts of
    /// iPhones in the list, matched by identifier, and the others (each once),
    /// leaving out this iPhone's own (an address it holds, or `ownIdentifier`).
    static func sort(_ adverts: [Advert], known: [OtherDevice], ownAddresses: Set<String>,
                     ownIdentifier: String? = nil) -> (known: [(OtherDevice, Advert)], unknown: [Advert]) {
        var seen = Set<String>()
        var knownOut: [(OtherDevice, Advert)] = []
        var unknown: [Advert] = []
        for advert in adverts {
            let key = advert.identifier.isEmpty ? advert.ip : advert.identifier
            guard !seen.contains(key) else { continue }
            seen.insert(key)
            if ownAddresses.contains(advert.ip) { continue }
            if let ownIdentifier, !ownIdentifier.isEmpty, advert.identifier == ownIdentifier { continue }
            if let device = known.first(where: { !$0.identifier.isEmpty && $0.identifier == advert.identifier }) {
                knownOut.append((device, advert))
            } else {
                unknown.append(advert)
            }
        }
        return (knownOut, unknown)
    }

    // MARK: Days left

    /// Whole days from today until `expires` (a profile's expiry), as My apps
    /// counts them; negative once it's past.
    static func daysLeft(until expires: Date, now: Date = Date(), calendar: Calendar = .current) -> Int {
        calendar.dateComponents([.day], from: calendar.startOfDay(for: now),
                                to: calendar.startOfDay(for: expires)).day ?? 0
    }
}

/// The remote pairing service's usual port, apart from `DeviceConnection` so
/// this file stays Foundation-only.
enum DeviceConnectionPorts {
    static let rsd: UInt16 = 49152
}
