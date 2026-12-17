import Foundation
import Testing
@testable import iLoaderX

@Suite("Tools › Devices: asking an address")
struct UnicastMDNSTests {

    // MARK: Building answers as mDNSResponder sends them

    private static func u16(_ v: Int) -> [UInt8] { [UInt8(v >> 8 & 0xFF), UInt8(v & 0xFF)] }

    private static func record(_ owner: [UInt8], _ type: UInt16, _ rdata: [UInt8]) -> [UInt8] {
        owner + u16(Int(type)) + [0x80, 0x01] + [0, 0, 0x11, 0x94] + u16(rdata.count) + rdata
    }

    private static func txt(_ entries: [String]) -> [UInt8] {
        entries.flatMap { [UInt8($0.utf8.count)] + Array($0.utf8) }
    }

    /// A response with PTR, SRV, TXT and A records, the later names
    /// compressed against the first, as mDNSResponder writes them.
    private static func fullAnswer(instance: String = "iPhone de Ana", port: Int = 49152,
                                   identifier: String = "1F3A-AB", ip: [UInt8] = [192, 168, 1, 20]) -> [UInt8] {
        var p: [UInt8] = [0, 0, 0x84, 0, 0, 0, 0, 1, 0, 0, 0, 3]
        let serviceAt = p.count                                   // 12
        let service = MDNS.name(MDNS.remotePairing)
        // PTR: _remotepairing._tcp.local → <instance>.<pointer to service>
        let instanceLabel = [UInt8(instance.utf8.count)] + Array(instance.utf8)
        let ptrRdata = instanceLabel + [0xC0, UInt8(serviceAt)]
        p += record(service, MDNS.ptr, ptrRdata)
        // The instance's name, as it sits in the PTR's data.
        let instanceAt = serviceAt + service.count + 10
        let instanceName: [UInt8] = [0xC0, UInt8(instanceAt)]
        let host = [UInt8(9)] + Array("Anas-iPho".utf8) + [5] + Array("local".utf8) + [0]
        let hostAt = p.count + instanceName.count + 10 + 6
        p += record(instanceName, MDNS.srv, [0, 0, 0, 0] + u16(port) + host)
        p += record(instanceName, MDNS.txt, txt(["identifier=\(identifier)", "authTag=x", "ver=26"]))
        p += record([0xC0, UInt8(hostAt)], MDNS.a, ip)
        return p
    }

    // MARK: Tests

    @Test func questionIsTheServicesPTR() {
        let q = MDNS.question(MDNS.remotePairing, kinds: [MDNS.ptr])
        #expect(Array(q[0..<12]) == [0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0])
        let name = MDNS.readName(q, 12)
        #expect(name?.labels == ["_remotepairing", "_tcp", "local"])
        #expect(Array(q.suffix(4)) == [0, 12, 0, 1])
        // An instance with a dot in its name is asked for as one label.
        let again = MDNS.question(["Ana.s iPhone", "_remotepairing", "_tcp", "local"], kinds: [MDNS.srv, MDNS.txt])
        #expect(again[5] == 2)
        #expect(MDNS.readName(again, 12)?.labels.first == "Ana.s iPhone")
    }

    @Test func fullAnswerGivesTheAdvert() {
        var answers = RemotePairingAnswers()
        answers.take(Self.fullAnswer(), from: "192.168.1.20")
        #expect(answers.missing.isEmpty)
        #expect(answers.adverts == [DeviceTargets.Advert(identifier: "1F3A-AB", authTag: "x", ip: "192.168.1.20", port: 49152)])
    }

    @Test func movedPortAndAddressFromTheARecord() {
        var answers = RemotePairingAnswers()
        // Answered from one address, but its A record names another.
        answers.take(Self.fullAnswer(port: 58004, ip: [10, 0, 0, 7]), from: "10.0.0.9")
        #expect(answers.adverts == [DeviceTargets.Advert(identifier: "1F3A-AB", authTag: "x", ip: "10.0.0.7", port: 58004)])
    }

    @Test func ptrAloneIsAskedAgainThenCompleted() {
        var answers = RemotePairingAnswers()
        let service = MDNS.name(MDNS.remotePairing)
        let instance = Array("iPhone".utf8)
        var p: [UInt8] = [0, 0, 0x84, 0, 0, 0, 0, 1, 0, 0, 0, 0]
        p += Self.record(service, MDNS.ptr, [UInt8(instance.count)] + instance + [0xC0, 12])
        answers.take(p, from: "192.168.1.30")
        #expect(answers.adverts.isEmpty)
        let missing = answers.missing
        #expect(missing.count == 1)
        #expect(missing.first?.from == "192.168.1.30")
        #expect(missing.first?.labels == ["iPhone", "_remotepairing", "_tcp", "local"])

        // The SRV and TXT asked for, without an A record: where it answered from.
        let owner = MDNS.name(["iPhone", "_remotepairing", "_tcp", "local"])
        var more: [UInt8] = [0, 0, 0x84, 0, 0, 0, 0, 2, 0, 0, 0, 0]
        more += Self.record(owner, MDNS.srv, [0, 0, 0, 0] + Self.u16(49152) + MDNS.name(["host", "local"]))
        more += Self.record(owner, MDNS.txt, Self.txt(["IDENTIFIER=ABC"]))
        answers.take(more, from: "192.168.1.30")
        #expect(answers.missing.isEmpty)
        #expect(answers.adverts == [DeviceTargets.Advert(identifier: "ABC", ip: "192.168.1.30", port: 49152)])
    }

    @Test func eachIPhoneOnce() {
        var answers = RemotePairingAnswers()
        answers.take(Self.fullAnswer(instance: "A"), from: "192.168.1.20")
        answers.take(Self.fullAnswer(instance: "B"), from: "192.168.1.20")
        answers.take(Self.fullAnswer(instance: "C", identifier: "OTHER", ip: [192, 168, 1, 21]), from: "192.168.1.21")
        #expect(answers.adverts.map(\.identifier) == ["1F3A-AB", "OTHER"])
    }

    @Test func brokenPacketsAreIgnored() {
        var answers = RemotePairingAnswers()
        let full = Self.fullAnswer()
        // Cut anywhere, it never reads past its end.
        for end in 0..<full.count {
            #expect(MDNS.parse(Array(full[0..<end])) == nil || end == full.count)
            answers.take(Array(full[0..<end]), from: "192.168.1.20")
        }
        // A pointer to itself.
        var loop: [UInt8] = [0, 0, 0x84, 0, 0, 0, 0, 1, 0, 0, 0, 0]
        loop += [0xC0, 12] + [0, 12, 0, 1, 0, 0, 0, 1, 0, 0]
        #expect(MDNS.parse(loop) == nil)
        // A label longer than what's left.
        #expect(MDNS.readName([40, 65, 66], 0) == nil)
        #expect(answers.adverts.isEmpty)
    }

    @Test func txtEntries() {
        let t = MDNS.txt(Self.txt(["identifier=AB=CD", "Flag", "identifier=second", "", "=nokey"]) + [9, 65])
        #expect(t["identifier"] == "AB=CD")
        #expect(t["flag"] == "")
        #expect(t.count == 3)
        #expect(t["a"] == "")
    }

    @Test func noAddressNoQuestion() {
        // Nothing valid to ask: returns at once.
        #expect(UnicastMDNS.remotePairingAdverts(at: ["127.0.0.1", "nope", ""], wait: 5).isEmpty)
    }
}

@Suite("Tools › Devices: pairing at an address")
struct UnicastAnnouncementTests {

    @Test func announcementReadsBack() throws {
        let packet = try #require(MDNS.announcement(instance: "1A2B-C3", host: ["iloaderx-1a2bc3", "local"],
                                                    ipv4: "192.168.1.5", port: 49999,
                                                    txt: ["name": "iLoader X", "identifier": "1A2B-C3"], ttl: 120))
        // A response, authoritative, no questions, four answers.
        #expect(Array(packet[0..<12]) == [0, 0, 0x84, 0, 0, 0, 0, 4, 0, 0, 0, 0])
        let records = try #require(MDNS.parse(packet))
        #expect(records.map(\.type) == [MDNS.ptr, MDNS.srv, MDNS.txt, MDNS.a])
        #expect(records[0].owner == MDNS.pairableHost)
        #expect(records[0].target == ["1A2B-C3"] + MDNS.pairableHost)
        #expect(records[1].target == ["iloaderx-1a2bc3", "local"])
        #expect(Array(records[1].rdata[4..<6]) == [0xC3, 0x4F])          // 49999
        #expect(MDNS.txt(records[2].rdata) == ["name": "iLoader X", "identifier": "1A2B-C3"])
        #expect(records[3].owner == ["iloaderx-1a2bc3", "local"])
        #expect(records[3].rdata == [192, 168, 1, 5])
        // Cache-flush on all but the PTR, and the TTL.
        let ptrAt = 12 + MDNS.name(MDNS.pairableHost).count
        #expect(Array(packet[(ptrAt + 2)..<(ptrAt + 8)]) == [0x00, 0x01, 0, 0, 0, 120])
        let srvOwner = MDNS.name(["1A2B-C3"] + MDNS.pairableHost)
        let srvAt = 12 + MDNS.name(MDNS.pairableHost).count + 10 + records[0].rdata.count
        #expect(Array(packet[(srvAt + srvOwner.count + 2)..<(srvAt + srvOwner.count + 4)]) == [0x80, 0x01])
    }

    @Test func goodbyeHasNoTTL() throws {
        let packet = try #require(MDNS.announcement(instance: "x", host: ["h", "local"], ipv4: "10.0.0.2",
                                                    port: 1, txt: [:], ttl: 0))
        let at = 12 + MDNS.name(MDNS.pairableHost).count
        #expect(Array(packet[(at + 4)..<(at + 8)]) == [0, 0, 0, 0])
        // An empty TXT is one empty string, as RFC 6763 § 6.1 asks.
        #expect(try #require(MDNS.parse(packet))[2].rdata == [0])
    }

    @Test func noAnnouncerWithoutAddresses() {
        #expect(UnicastAnnouncer(target: "127.0.0.1", instance: "x", host: ["h", "local"], ownIPv4: "10.0.0.2",
                                 port: 1, txt: [:]) == nil)
        #expect(UnicastAnnouncer(target: "10.0.0.3", instance: "x", host: ["h", "local"], ownIPv4: "nope",
                                 port: 1, txt: [:]) == nil)
        #expect(MDNS.announcement(instance: "x", host: ["h"], ipv4: "300.1.1.1", port: 1, txt: [:], ttl: 1) == nil)
    }
}
