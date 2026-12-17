import Foundation
import Testing
@testable import iLoaderX

@Suite("Tools › Devices")
struct DeviceTargetsTests {

    private static let udidA = "00008110-000A1B2C3D4E5F6A"
    private static let udidB = "0123456789abcdef0123456789abcdef01234567"

    /// A list of its own in a temporary folder, and defaults of its own.
    private func targets(_ name: String = #function) throws -> (DeviceTargets, UserDefaults, URL) {
        let suite = "DeviceTargetsTests.\(name)"
        let defaults = try #require(UserDefaults(suiteName: suite))
        defaults.removePersistentDomain(forName: suite)
        let root = FileManager.default.temporaryDirectory
            .appendingPathComponent("DeviceTargetsTests-\(UUID().uuidString)", isDirectory: true)
        return (DeviceTargets(root: root, defaults: defaults), defaults, root)
    }

    private func pairing(_ targets: DeviceTargets, _ udid: String) throws {
        let file = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString + ".plist")
        try Data("<plist/>".utf8).write(to: file)
        try targets.keepPairing(from: file.path, for: udid)
    }

    @Test func udidsAndAddresses() {
        #expect(DeviceTargets.validUDID(Self.udidA))
        #expect(DeviceTargets.validUDID(Self.udidB))
        for bad in ["", "-abc", "../etc", "a/b", "ab cd", String(repeating: "a", count: 65), "àbc"] {
            #expect(!DeviceTargets.validUDID(bad), "\(bad)")
        }
        for good in ["192.168.1.20", "10.0.0.1", "172.16.4.255", "223.1.1.1"] {
            #expect(DeviceTargets.validIPv4(good), "\(good)")
        }
        for bad in ["", "192.168.1", "192.168.1.256", "192.168.01.2", "0.1.2.3", "127.0.0.1",
                    "224.0.0.251", "255.255.255.255", "1.2.3.4.5", "a.b.c.d", "1..2.3", " 1.2.3.4"] {
            #expect(!DeviceTargets.validIPv4(bad), "\(bad)")
        }
    }

    @Test func rememberSelectForget() throws {
        let (targets, _, root) = try targets()
        defer { try? FileManager.default.removeItem(at: root) }
        #expect(targets.listed().isEmpty)
        #expect(targets.currentUDID == nil)

        try targets.remember(Self.udidA) { $0.name = "Anna's iPhone"; $0.model = "iPhone16,2"; $0.identifier = "ID-A" }
        try targets.remember(Self.udidB) { $0.name = "Ben's iPhone" }
        try targets.remember(Self.udidA) { $0.ios = "27.0" }
        #expect(targets.listed().map(\.udid) == [Self.udidA, Self.udidB])
        #expect(targets.find(Self.udidA)?.name == "Anna's iPhone")
        #expect(targets.find(Self.udidA)?.ios == "27.0")
        #expect(targets.find(Self.udidA)?.title == "Anna's iPhone")

        // No pairing yet: it can't be selected.
        #expect(throws: DeviceTargets.Failure.noPairing) { try targets.select(Self.udidA) }
        #expect(throws: DeviceTargets.Failure.unknown) { try targets.select("FFFF") }
        try pairing(targets, Self.udidA)
        #expect(targets.hasPairing(Self.udidA))
        try targets.select(Self.udidA)
        #expect(targets.currentUDID == Self.udidA)
        #expect(targets.selected?.name == "Anna's iPhone")

        // A pairing file gone leaves it selected, so the next run pairs it again.
        try FileManager.default.removeItem(at: targets.pairingURL(Self.udidA))
        #expect(targets.currentUDID == Self.udidA)

        // Forgotten: this iPhone is selected again, and its folder goes.
        try pairing(targets, Self.udidA)
        #expect(targets.forget(Self.udidA))
        #expect(!targets.forget(Self.udidA))
        #expect(targets.currentUDID == nil)
        #expect(!FileManager.default.fileExists(atPath: targets.folder(Self.udidA).path))
        #expect(targets.listed().map(\.udid) == [Self.udidB])

        try targets.select(nil)
        #expect(targets.currentUDID == nil)
        #expect(throws: DeviceTargets.Failure.notAUDID("../x")) { try targets.remember("../x") { _ in } }
    }

    @Test func addresses() throws {
        let (targets, _, root) = try targets()
        defer { try? FileManager.default.removeItem(at: root) }
        try targets.remember(Self.udidA) { _ in }
        let then = Date(timeIntervalSince1970: 1_800_000_000)
        try targets.noteIP(Self.udidA, ip: "192.168.1.20", how: .pairing, now: then)
        var device = try #require(targets.find(Self.udidA))
        #expect(device.ip == "192.168.1.20")
        #expect(device.how == .pairing)
        #expect(device.ipAt == then)
        #expect(device.port == nil)

        // A port found by the network goes with the address…
        try targets.noteIP(Self.udidA, ip: "192.168.1.20", how: .network, port: 50123)
        #expect(targets.find(Self.udidA)?.port == 50123)
        // …and the usual one isn't kept.
        try targets.noteIP(Self.udidA, ip: "192.168.1.20", how: .network, port: 49152)
        #expect(targets.find(Self.udidA)?.port == nil)
        try targets.noteIP(Self.udidA, ip: "192.168.1.20", how: .network, port: 50123)
        // A new address drops it.
        try targets.noteIP(Self.udidA, ip: "192.168.1.31", how: .typed)
        device = try #require(targets.find(Self.udidA))
        #expect(device.ip == "192.168.1.31")
        #expect(device.how == .typed)
        #expect(device.port == nil)

        #expect(throws: DeviceTargets.Failure.notAnAddress("127.0.0.1")) {
            try targets.noteIP(Self.udidA, ip: "127.0.0.1", how: .typed)
        }
        // An iPhone not in the list isn't added by an address.
        try targets.noteIP(Self.udidB, ip: "192.168.1.40", how: .network)
        #expect(targets.find(Self.udidB) == nil)
    }

    @Test func damagedListLosesOnlyWhatItCantRead() throws {
        let (targets, _, root) = try targets()
        defer { try? FileManager.default.removeItem(at: root) }
        try FileManager.default.createDirectory(at: root, withIntermediateDirectories: true)
        let raw = """
        [{"udid": "\(Self.udidA)", "name": 5, "ip": "999.1.1.1", "how": "magic", "port": 0, "ios": "26.4"},
         {"udid": "../evil"}, {"name": "no udid"}, "junk",
         {"udid": "\(Self.udidA)", "name": "duplicate"},
         {"udid": "\(Self.udidB)", "ip": "10.0.0.7", "how": "typed", "seen": 1800000000}]
        """
        try Data(raw.utf8).write(to: root.appendingPathComponent(DeviceTargets.registryName))
        let listed = targets.listed()
        #expect(listed.map(\.udid) == [Self.udidA, Self.udidB])
        #expect(listed[0].name == "")
        #expect(listed[0].ip == "")
        #expect(listed[0].how == nil)
        #expect(listed[0].port == nil)
        #expect(listed[0].ios == "26.4")
        #expect(listed[1].ip == "10.0.0.7")
        #expect(listed[1].how == .typed)
        #expect(listed[1].seen == Date(timeIntervalSince1970: 1_800_000_000))
    }

    /// The authTag a `_remotepairing._tcp` service publishes: SipHash-2-4's
    /// own vector, the vectors rust-core checks against idevice's
    /// `compute_auth_tag` (pairing.rs), and what isn't it.
    @Test func authTag() {
        let key = (0..<16).map(UInt8.init)
        #expect(DeviceTargets.siphash24(key: key, message: (0..<15).map(UInt8.init)) == 0xa129ca6149be45e5)
        #expect(DeviceTargets.siphash24(key: key, message: []) == 0x726fdb47dd0e0e31)
        let hex = key.map { String(format: "%02x", $0) }.joined()
        let id = "5A7B2C9D-1E3F-4A5B-8C7D-9E0F1A2B3C4D"
        #expect(Data(DeviceTargets.authTag(altIRK: key, identifier: id)!).base64EncodedString() == "FOfW5DSk")
        #expect(DeviceTargets.authTagMatches(altIRK: hex, identifier: id, tag: "FOfW5DSk"))
        #expect(DeviceTargets.authTagMatches(altIRK: hex.uppercased(), identifier: id, tag: "FOfW5DSk"))
        // idevice's own test vector (peer_device.rs): an iPhone's altIRK, identifier and authTag.
        let irk = Data(base64Encoded: "Mgp6ZGPzXM2ku9br46vsiw==")!.map { String(format: "%02x", $0) }.joined()
        #expect(DeviceTargets.authTagMatches(altIRK: irk, identifier: "2BE6E510-0325-4365-923E-B14C6F57DB3A",
                                             tag: "kXjlTr2l"))
        for (k, i, t) in [(String(repeating: "78", count: 16), id, "FOfW5DSk"), (hex, id + "0", "FOfW5DSk"),
                          (hex, id, "FOfW5DSl"), (hex, id, "not base64!"), (hex, id, ""), (hex, "", "FOfW5DSk"),
                          (String(hex.dropLast(2)), id, "FOfW5DSk"), ("", id, "FOfW5DSk"),
                          (String(repeating: "zz", count: 16), id, "FOfW5DSk"),
                          (hex, id, Data("1234567".utf8).base64EncodedString())] {
            #expect(!DeviceTargets.authTagMatches(altIRK: k, identifier: i, tag: t), "\(k) \(i) \(t)")
        }
        #expect(DeviceTargets.authTag(altIRK: Array(key.prefix(15)), identifier: id) == nil)
    }

    /// Whose an advert is: its identifier is opaque, the authTag its altIRK
    /// makes says; one paired before the altIRK was kept, by the identifier
    /// pairing gave or the address it last answered at.
    @Test func advertsByAuthTag() throws {
        func tag(_ id: String, _ byte: UInt8) -> String {
            Data(DeviceTargets.authTag(altIRK: Array(repeating: byte, count: 16), identifier: id)!).base64EncodedString()
        }
        var anna = OtherDevice(udid: Self.udidA)
        anna.identifier = "ID-A"
        anna.altIRK = String(repeating: "6b", count: 16)
        var ben = OtherDevice(udid: Self.udidB)    // paired before the altIRK was kept
        ben.identifier = "ID-B"
        ben.ip = "192.168.1.70"
        let adverts = [
            // The identifier pairing gave, with someone else's authTag: not Anna.
            DeviceTargets.Advert(identifier: "ID-A", authTag: tag("ID-A", 1), ip: "192.168.1.40", port: 49152),
            DeviceTargets.Advert(identifier: "OPAQUE-A", authTag: tag("OPAQUE-A", 0x6b), ip: "192.168.1.50", port: 49152),
            DeviceTargets.Advert(identifier: "OPAQUE-A", authTag: tag("OPAQUE-A", 0x6b), ip: "192.168.1.50", port: 49152),
            DeviceTargets.Advert(identifier: "OPAQUE-ME", authTag: tag("OPAQUE-ME", 2), ip: "192.168.1.10", port: 49152),
            DeviceTargets.Advert(identifier: "OPAQUE-B", authTag: tag("OPAQUE-B", 3), ip: "192.168.1.70", port: 49152),
            DeviceTargets.Advert(identifier: "OPAQUE-C", authTag: tag("OPAQUE-C", 4), ip: "192.168.1.60", port: 50000),
        ]
        #expect(DeviceTargets.advert(for: anna, in: adverts)?.ip == "192.168.1.50")
        #expect(DeviceTargets.advert(for: ben, in: adverts)?.ip == "192.168.1.70")
        #expect(DeviceTargets.canTell(adverts[0], from: anna))
        #expect(!DeviceTargets.canTell(adverts[0], from: ben))
        var nobody = OtherDevice(udid: "00008110-00000000000000C3")
        #expect(DeviceTargets.advert(for: nobody, in: adverts) == nil)
        #expect(!nobody.canBeFound)
        nobody.identifier = "ID-B"
        #expect(DeviceTargets.advert(for: nobody, in: [DeviceTargets.Advert(identifier: "ID-B", ip: "10.0.0.2", port: 1)])?.ip
                == "10.0.0.2")
        let sorted = DeviceTargets.sort(adverts, known: [anna, ben], ownAddresses: ["192.168.1.10"])
        #expect(sorted.known.map(\.0.udid) == [Self.udidA, Self.udidB])
        #expect(sorted.known.map(\.1.ip) == ["192.168.1.50", "192.168.1.70"])
        #expect(sorted.unknown.map(\.identifier) == ["ID-A", "OPAQUE-C"])

        // Kept in the list, and an altIRK that isn't one read as none.
        let (targets, _, root) = try targets()
        defer { try? FileManager.default.removeItem(at: root) }
        try targets.remember(Self.udidA) { $0.altIRK = anna.altIRK }
        #expect(targets.find(Self.udidA)?.altIRK == anna.altIRK)
        let decoded = try JSONDecoder().decode(OtherDevice.self,
                                               from: Data(#"{"udid":"x","altIRK":"nothex"}"#.utf8))
        #expect(decoded.altIRK == "")
    }

    @Test func daysLeft() {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(identifier: "UTC")!
        let now = Date(timeIntervalSince1970: 1_800_000_000)   // 2027-01-15 08:00 UTC
        #expect(DeviceTargets.daysLeft(until: now.addingTimeInterval(7 * 86_400), now: now, calendar: calendar) == 7)
        #expect(DeviceTargets.daysLeft(until: now.addingTimeInterval(3_600), now: now, calendar: calendar) == 0)
        #expect(DeviceTargets.daysLeft(until: now.addingTimeInterval(-86_400), now: now, calendar: calendar) == -1)
    }

    /// The apps iLoader X installed are kept for each iPhone, with their
    /// profile's expiry as the iPhone's own profiles said: an app refreshed
    /// elsewhere lasts as its newest profile says (siboot X's "expired" fix).
    @Test func ledgerForEachIPhone() throws {
        let suite = "DeviceTargetsTests.ledger"
        let defaults = try #require(UserDefaults(suiteName: suite))
        defaults.removePersistentDomain(forName: suite)
        defer { defaults.removePersistentDomain(forName: suite) }
        let installedAt = Date(timeIntervalSince1970: 1_800_000_000)
        InstalledAppsLedger.record("com.a.app.TEAM", defaults: defaults, device: nil, now: installedAt)
        InstalledAppsLedger.record("com.b.app.TEAM", defaults: defaults, device: Self.udidA, now: installedAt)
        InstalledAppsLedger.record("com.c.app.TEAM", defaults: defaults, device: Self.udidA, now: installedAt)
        #expect(InstalledAppsLedger.installed(defaults, device: nil) == ["com.a.app.TEAM"])
        #expect(InstalledAppsLedger.installed(defaults, device: Self.udidA) == ["com.b.app.TEAM", "com.c.app.TEAM"])
        #expect(InstalledAppsLedger.installed(defaults, device: Self.udidB).isEmpty)

        // Nothing read yet: no days to tell.
        #expect(InstalledAppsLedger.entries(defaults, device: Self.udidA).allSatisfy { $0.expires == nil })

        // Refreshed elsewhere: its newest profile lasts longer than iLoader X's install would say.
        let later = installedAt.addingTimeInterval(9 * 86_400)
        let sooner = installedAt.addingTimeInterval(2 * 86_400)
        let changed = InstalledAppsLedger.sync(["com.b.app.TEAM": ("Bee", later),
                                                "com.c.app.TEAM": ("Cee", sooner),
                                                "com.other.app": ("Other", sooner)],
                                               defaults: defaults, device: Self.udidA)
        #expect(changed)
        #expect(!InstalledAppsLedger.sync(["com.b.app.TEAM": ("Bee", later)], defaults: defaults, device: Self.udidA))
        let entries = InstalledAppsLedger.entries(defaults, device: Self.udidA)
        #expect(entries.map(\.name) == ["Cee", "Bee"])
        #expect(entries[1].daysLeft(now: installedAt) == 9)
        #expect(entries[0].installed == installedAt)
        // This iPhone's are untouched.
        #expect(InstalledAppsLedger.entries(defaults, device: nil).map(\.name) == ["com.a.app.TEAM"])

        // Deleted on the iPhone: forgotten, with what was noted of it.
        InstalledAppsLedger.keep(["com.b.app.TEAM"], defaults: defaults, device: Self.udidA)
        #expect(InstalledAppsLedger.entries(defaults, device: Self.udidA).map(\.bundleID) == ["com.b.app.TEAM"])
        InstalledAppsLedger.record("com.c.app.TEAM", defaults: defaults, device: Self.udidA, now: installedAt)
        #expect(InstalledAppsLedger.entries(defaults, device: Self.udidA).first { $0.bundleID == "com.c.app.TEAM" }?.expires == nil)

        InstalledAppsLedger.forget(device: Self.udidA, defaults: defaults)
        #expect(InstalledAppsLedger.installed(defaults, device: Self.udidA).isEmpty)
        #expect(InstalledAppsLedger.installed(defaults, device: nil) == ["com.a.app.TEAM"])
    }
}
