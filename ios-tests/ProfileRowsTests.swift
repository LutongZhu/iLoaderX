import Foundation
import Testing
@testable import iLoaderX

private let now = Date(timeIntervalSince1970: 1_800_000_000)
private let day: TimeInterval = 86_400
private let ours = Data([1])
private let newer = Data([2])

private func profile(_ uuid: String, _ full: String, endsIn: TimeInterval?, madeDaysAgo: TimeInterval = 10,
                     certificates: Set<Data> = [ours]) -> ProfileRows.Profile {
    .init(uuid: uuid, name: uuid, applicationIdentifier: full, team: "TEAM123456",
          expires: endsIn.map { now.addingTimeInterval($0) },
          created: now.addingTimeInterval(-madeDaysAgo * day), certificates: certificates)
}

private let apps = [
    ProfileRows.App(bundleID: "com.a.TEAM123456", name: "A", applicationIdentifier: "TEAM123456.com.a.TEAM123456"),
    ProfileRows.App(bundleID: "com.b", name: "B", applicationIdentifier: ""),
    ProfileRows.App(bundleID: "com.w.x", name: "W", applicationIdentifier: ""),
]

@Suite("Tools › Profiles")
struct ProfileRowsTests {

    private let rows = ProfileRows.rows(profiles: [
        profile("E", "TEAM123456.com.a.TEAM123456", endsIn: -day),
        profile("OLD", "TEAM123456.com.a.TEAM123456", endsIn: 2 * day, madeDaysAgo: 5),
        profile("NEW", "TEAM123456.com.a.TEAM123456", endsIn: 6 * day, madeDaysAgo: 1, certificates: [ours, newer]),
        profile("WID", "TEAM123456.com.w.*", endsIn: 3 * day),
        profile("U", "TEAM123456.com.gone", endsIn: 4 * day),
        profile("BX", "TEAM123456.com.b.widget", endsIn: 4 * day),
        profile("NODATE", "TEAM123456.com.b", endsIn: nil),
        profile("", "TEAM123456.com.b", endsIn: 4 * day),
        profile("OTHERCERT", "TEAM123456.com.b.widget", endsIn: 2 * day, certificates: [Data([9])]),
    ], apps: apps, now: now)

    @Test("Each profile's state, as siboot X says it")
    func states() {
        let states = Dictionary(uniqueKeysWithValues: rows.map { ($0.uuid, $0.state) })
        #expect(states == ["E": .expired, "OLD": .replaced, "NEW": .inUse, "WID": .wildcard, "U": .unused,
                           "BX": .inUse, "NODATE": .expired, "OTHERCERT": .inUse])
        // One without a UUID can't be removed by it, so it isn't listed.
        #expect(!rows.contains { $0.uuid.isEmpty })
    }

    @Test("Only expired, unused and replaced ones can go; a valid wildcard stays")
    func removable() {
        #expect(Set(rows.filter(\.isRemovable).map(\.uuid)) == ["E", "OLD", "U", "NODATE"])
        #expect(rows.first { $0.uuid == "WID" }?.isRemovable == false)
    }

    @Test("Removable first, then by the day they end")
    func order() {
        #expect(rows.map(\.uuid) == ["NODATE", "E", "OLD", "U", "OTHERCERT", "WID", "BX", "NEW"])
    }

    @Test("The apps each covers: by its identifier, an extension's, or a wildcard")
    func covered() {
        #expect(rows.first { $0.uuid == "NEW" }?.apps == ["A"])
        #expect(rows.first { $0.uuid == "BX" }?.apps == ["B"])
        #expect(rows.first { $0.uuid == "WID" }?.apps == ["W"])
        #expect(rows.first { $0.uuid == "WID" }?.appID == "com.w.*")
    }

    @Test("A newer profile replaces only one whose certificates it lists")
    func replacedNeedsTheCertificates() {
        let alone = ProfileRows.rows(profiles: [
            profile("OLD", "TEAM123456.com.b", endsIn: 2 * day),
            profile("NEW", "TEAM123456.com.b", endsIn: 6 * day, certificates: [newer]),
        ], apps: apps, now: now)
        #expect(alone.allSatisfy { $0.state == .inUse })
    }

    @Test("A profile read out of misagent's blob")
    func readsTheBlob() throws {
        let plist: [String: Any] = ["UUID": "X", "Name": "Delta", "TeamIdentifier": ["T1"],
                                    "Entitlements": ["application-identifier": "T1.com.d"],
                                    "ExpirationDate": now, "DeveloperCertificates": [ours]]
        let xml = try PropertyListSerialization.data(fromPropertyList: plist, format: .xml, options: 0)
        var blob = Data([0x30, 0x82, 0, 0])
        blob.append(xml)
        blob.append(Data([0xa0, 0]))
        let read = try #require(ProfileRows.plist(inProfile: blob).flatMap(ProfileRows.profile(from:)))
        #expect(read == ProfileRows.Profile(uuid: "X", name: "Delta", applicationIdentifier: "T1.com.d", team: "T1",
                                            expires: now, created: nil, certificates: [ours]))
        #expect(ProfileRows.appID(of: read) == "com.d")
        #expect(ProfileRows.profile(from: ["Name": "no UUID"]) == nil)
        #expect(ProfileRows.plist(inProfile: Data("nothing".utf8)) == nil)
    }

    @Test("Every installed app counts, TestFlight's too")
    func installedApps() {
        let listed = ProfileRows.apps(from: [
            ["CFBundleIdentifier": "com.tf", "CFBundleName": "TF",
             "Entitlements": ["application-identifier": "Z.com.tf"]],
            ["CFBundleName": "no identifier"],
            ["CFBundleIdentifier": "com.x", "CFBundleDisplayName": ""],
        ])
        #expect(listed == [.init(bundleID: "com.tf", name: "TF", applicationIdentifier: "Z.com.tf"),
                           .init(bundleID: "com.x", name: "com.x", applicationIdentifier: "")])
    }
}
