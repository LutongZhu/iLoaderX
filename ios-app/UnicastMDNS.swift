import Foundation
#if canImport(Darwin)
import Darwin
#else
import Glibc
#endif

// Asking one address which `_remotepairing._tcp` service it has, as siboot X
// does for an address typed or last known (`browse(ask=[ip])`): a legacy
// unicast mDNS question (RFC 6762 § 6.7), sent from a port other than 5353,
// which mDNSResponder answers to that port, so it reaches an iPhone even
// where the Wi-Fi drops multicast (client isolation, some mesh and office
// networks), and needs no multicast entitlement. Foundation and POSIX only,
// so the tests run anywhere.

/// The few DNS pieces the question and its answers take.
enum MDNS {
    static let port: UInt16 = 5353
    static let a: UInt16 = 1
    static let ptr: UInt16 = 12
    static let txt: UInt16 = 16
    static let srv: UInt16 = 33
    /// `_remotepairing._tcp.local`, the service every iPhone's RemotePairing
    /// listener publishes.
    static let remotePairing = ["_remotepairing", "_tcp", "local"]

    /// One answer: its owner's labels, its type, its data, and for a PTR the
    /// name it points to, for an SRV the host it names.
    struct Record: Equatable {
        let owner: [String]
        let type: UInt16
        let rdata: [UInt8]
        let target: [String]?
    }

    /// A name as compared: its labels, lower case, joined with dots.
    static func key(_ labels: [String]) -> String {
        labels.map { $0.lowercased() }.joined(separator: ".")
    }

    /// A name in wire form. Labels are kept whole, so an instance name with
    /// a dot in it is asked for as it was answered.
    static func name(_ labels: [String]) -> [UInt8] {
        var out: [UInt8] = []
        for label in labels where !label.isEmpty {
            let bytes = Array(label.utf8.prefix(63))
            out.append(UInt8(bytes.count))
            out += bytes
        }
        out.append(0)
        return out
    }

    /// A query with one question per kind, about `labels`; ID 0, no flags.
    static func question(_ labels: [String], kinds: [UInt16]) -> [UInt8] {
        var packet: [UInt8] = [0, 0, 0, 0, UInt8(kinds.count >> 8), UInt8(kinds.count & 0xFF), 0, 0, 0, 0, 0, 0]
        for kind in kinds {
            packet += name(labels)
            packet += [UInt8(kind >> 8), UInt8(kind & 0xFF), 0, 1]
        }
        return packet
    }

    /// A name at `start`, following compression pointers; where the record
    /// goes on after it. Nil when it runs off the packet or loops.
    static func readName(_ p: [UInt8], _ start: Int) -> (labels: [String], next: Int)? {
        var labels: [String] = []
        var i = start
        var end: Int?
        var jumps = 0
        while true {
            guard i >= 0, i < p.count else { return nil }
            let n = Int(p[i])
            if n == 0 {
                i += 1
                break
            }
            if n & 0xC0 == 0xC0 {
                guard i + 1 < p.count, jumps < 64 else { return nil }
                if end == nil { end = i + 2 }
                i = ((n & 0x3F) << 8) | Int(p[i + 1])
                jumps += 1
                continue
            }
            guard n < 64, i + 1 + n <= p.count, labels.count < 128 else { return nil }
            labels.append(String(decoding: p[(i + 1)..<(i + 1 + n)], as: UTF8.self))
            i += 1 + n
        }
        return (labels, end ?? i)
    }

    /// Every record of a response (answers, authority and additional
    /// sections); nil when it isn't one that reads to its end.
    static func parse(_ p: [UInt8]) -> [Record]? {
        guard p.count >= 12 else { return nil }
        func u16(_ i: Int) -> Int { Int(p[i]) << 8 | Int(p[i + 1]) }
        let questions = u16(4)
        let records = u16(6) + u16(8) + u16(10)
        var i = 12
        for _ in 0..<questions {
            guard let name = readName(p, i), name.next + 4 <= p.count else { return nil }
            i = name.next + 4
        }
        var out: [Record] = []
        for _ in 0..<records {
            guard let name = readName(p, i), name.next + 10 <= p.count else { return nil }
            let type = UInt16(u16(name.next))
            let length = u16(name.next + 8)
            let start = name.next + 10
            guard start + length <= p.count else { return nil }
            var target: [String]?
            if type == ptr {
                target = readName(p, start)?.labels
            } else if type == srv, length >= 7 {
                target = readName(p, start + 6)?.labels
            }
            out.append(Record(owner: name.labels, type: type, rdata: Array(p[start..<(start + length)]),
                              target: target))
            i = start + length
        }
        return out
    }

    /// A TXT record's `key=value` strings; keys in lower case, the first of
    /// each kept.
    static func txt(_ rdata: [UInt8]) -> [String: String] {
        var out: [String: String] = [:]
        var i = 0
        while i < rdata.count {
            let n = Int(rdata[i])
            let end = min(rdata.count, i + 1 + n)
            let entry = String(decoding: rdata[(i + 1)..<max(i + 1, end)], as: UTF8.self)
            i += 1 + n
            let parts = entry.split(separator: "=", maxSplits: 1, omittingEmptySubsequences: false)
            guard let first = parts.first, !first.isEmpty else { continue }
            let k = first.lowercased()
            if out[k] == nil { out[k] = parts.count > 1 ? String(parts[1]) : "" }
        }
        return out
    }
}

/// What answers to the question say, gathered: each `_remotepairing._tcp`
/// instance with its port, host, TXT and where its answer came from.
struct RemotePairingAnswers {
    struct Instance: Equatable {
        /// Its name, as answered, to ask for its SRV and TXT by.
        var labels: [String]
        /// The address its first answer came from.
        var from: String
        var port: UInt16 = 0
        var host = ""
        var txt: [String: String]?
    }

    private(set) var instances: [String: Instance] = [:]
    /// Host names' IPv4 addresses, from A records.
    private var hosts: [String: String] = [:]
    private static let service = MDNS.key(MDNS.remotePairing)

    mutating func take(_ packet: [UInt8], from sender: String) {
        guard let records = MDNS.parse(packet) else { return }
        for record in records {
            let owner = MDNS.key(record.owner)
            let ofService = owner.hasSuffix("." + Self.service)
            switch record.type {
            case MDNS.ptr where owner == Self.service:
                guard let target = record.target, !target.isEmpty else { continue }
                let key = MDNS.key(target)
                if instances[key] == nil { instances[key] = Instance(labels: target, from: sender) }
            case MDNS.srv where ofService && record.rdata.count >= 7:
                var instance = instances[owner] ?? Instance(labels: record.owner, from: sender)
                instance.port = UInt16(record.rdata[4]) << 8 | UInt16(record.rdata[5])
                instance.host = MDNS.key(record.target ?? [])
                instances[owner] = instance
            case MDNS.txt where ofService:
                var instance = instances[owner] ?? Instance(labels: record.owner, from: sender)
                instance.txt = MDNS.txt(record.rdata)
                instances[owner] = instance
            case MDNS.a where record.rdata.count == 4:
                hosts[owner] = record.rdata.map(String.init).joined(separator: ".")
            default:
                continue
            }
        }
    }

    /// Instances answered without their port or TXT: asked again, of the
    /// address that answered.
    var missing: [Instance] {
        instances.keys.sorted().compactMap { key in
            let instance = instances[key]!
            return instance.port == 0 || instance.txt == nil ? instance : nil
        }
    }

    /// Each iPhone once (by its identifier, else its address): the address
    /// its A record gives, else where it answered from.
    var adverts: [DeviceTargets.Advert] {
        var out: [DeviceTargets.Advert] = []
        var seen = Set<String>()
        for key in instances.keys.sorted() {
            let instance = instances[key]!
            guard instance.port != 0 else { continue }
            let identifier = instance.txt?["identifier"] ?? ""
            let ip = hosts[instance.host] ?? instance.from
            guard DeviceTargets.validIPv4(ip), seen.insert(identifier.isEmpty ? ip : identifier).inserted
            else { continue }
            out.append(DeviceTargets.Advert(identifier: identifier, authTag: instance.txt?["authtag"] ?? "",
                                            ip: ip, port: instance.port))
        }
        return out
    }
}

enum UnicastMDNS {
    /// The `_remotepairing._tcp` services `addresses` answer with: the PTR
    /// question to each, then, for an instance answered without its port or
    /// TXT, its SRV and TXT asked at once of the address that answered. Done
    /// as soon as every address answered in full, else after `wait` for each
    /// round. Blocks: never on the main thread.
    static func remotePairingAdverts(at addresses: [String], wait: TimeInterval = 1.5) -> [DeviceTargets.Advert] {
        var targets: [String] = []
        for address in addresses where DeviceTargets.validIPv4(address) && !targets.contains(address) {
            targets.append(address)
        }
        guard !targets.isEmpty else { return [] }
        #if canImport(Darwin)
        let fd = socket(AF_INET, SOCK_DGRAM, 0)
        #else
        let fd = socket(AF_INET, Int32(SOCK_DGRAM.rawValue), 0)
        #endif
        guard fd >= 0 else { return [] }
        defer { close(fd) }

        var local = address(nil, port: 0)
        let bound = withUnsafePointer(to: &local) {
            $0.withMemoryRebound(to: sockaddr.self, capacity: 1) {
                bind(fd, $0, socklen_t(MemoryLayout<sockaddr_in>.size))
            }
        }
        guard bound == 0 else { return [] }

        func send(_ packet: [UInt8], to ip: String) {
            var remote = address(ip, port: MDNS.port)
            _ = withUnsafePointer(to: &remote) { pointer in
                pointer.withMemoryRebound(to: sockaddr.self, capacity: 1) { to in
                    packet.withUnsafeBytes {
                        sendto(fd, $0.baseAddress, packet.count, 0, to, socklen_t(MemoryLayout<sockaddr_in>.size))
                    }
                }
            }
        }

        var answers = RemotePairingAnswers()
        let question = MDNS.question(MDNS.remotePairing, kinds: [MDNS.ptr])
        targets.forEach { send(question, to: $0) }
        var deadline = Date().addingTimeInterval(wait)
        var askedAgain = false
        var answered = Set<String>()
        var buffer = [UInt8](repeating: 0, count: 9000)
        while true {
            let left = deadline.timeIntervalSinceNow
            if left <= 0 {
                let missing = answers.missing
                if askedAgain || missing.isEmpty { break }
                for instance in missing {
                    send(MDNS.question(instance.labels, kinds: [MDNS.srv, MDNS.txt]), to: instance.from)
                }
                deadline = Date().addingTimeInterval(wait)
                askedAgain = true
                continue
            }
            var waiting = pollfd(fd: fd, events: Int16(POLLIN), revents: 0)
            let ready = poll(&waiting, 1, Int32(max(1, (left * 1000).rounded(.up))))
            if ready < 0 {
                if errno == EINTR { continue }
                break
            }
            guard ready > 0 else { continue }
            var sender = sockaddr_in()
            var length = socklen_t(MemoryLayout<sockaddr_in>.size)
            let count = withUnsafeMutablePointer(to: &sender) { pointer in
                pointer.withMemoryRebound(to: sockaddr.self, capacity: 1) { from in
                    buffer.withUnsafeMutableBytes { recvfrom(fd, $0.baseAddress, $0.count, 0, from, &length) }
                }
            }
            guard count > 0 else {
                if count < 0, errno != EINTR, errno != EAGAIN { break }
                continue
            }
            let from = text(sender.sin_addr)
            answers.take(Array(buffer[0..<count]), from: from)
            answered.insert(from)
            let missing = answers.missing
            if missing.isEmpty {
                // Each address asked has answered, every instance in full.
                if !answers.instances.isEmpty, targets.allSatisfy(answered.contains) { break }
            } else if !askedAgain {
                for instance in missing {
                    send(MDNS.question(instance.labels, kinds: [MDNS.srv, MDNS.txt]), to: instance.from)
                }
                deadline = Date().addingTimeInterval(wait)
                askedAgain = true
            }
        }
        return answers.adverts
    }

    /// An IPv4 socket address; any address when `ip` is nil.
    private static func address(_ ip: String?, port: UInt16) -> sockaddr_in {
        var a = sockaddr_in()
        #if canImport(Darwin)
        a.sin_len = UInt8(MemoryLayout<sockaddr_in>.size)
        #endif
        a.sin_family = sa_family_t(AF_INET)
        a.sin_port = port.bigEndian
        if let ip {
            _ = inet_pton(AF_INET, ip, &a.sin_addr)
        } else {
            a.sin_addr.s_addr = INADDR_ANY
        }
        return a
    }

    private static func text(_ address: in_addr) -> String {
        var address = address
        var out = [CChar](repeating: 0, count: Int(INET_ADDRSTRLEN))
        guard inet_ntop(AF_INET, &address, &out, socklen_t(out.count)) != nil else { return "" }
        return String(cString: out)
    }
}

// MARK: - Announcing the pairable host to one address

extension MDNS {
    /// The pairing host's service, the one Settings › Developer Mode lists
    /// as “Pair with …”.
    static let pairableHost = ["_remotepairing-pairable-host", "_tcp", "local"]

    /// An unsolicited response announcing `instance` of `service` at
    /// `ipv4`:`port` (RFC 6762 § 8.3), as siboot X's announcer sends it: no
    /// questions; PTR, then SRV, TXT and A with the cache-flush bit. A TTL of
    /// 0 is the goodbye. TXT entries go in key order.
    static func announcement(service: [String] = pairableHost, instance: String, host: [String],
                             ipv4: String, port: UInt16, txt: [String: String], ttl: UInt32) -> [UInt8]? {
        var address = in_addr()
        guard inet_pton(AF_INET, ipv4, &address) == 1 else { return nil }
        let octets = withUnsafeBytes(of: address.s_addr) { Array($0) }   // network order already
        let full = [instance] + service
        var text: [UInt8] = []
        for key in txt.keys.sorted() {
            let entry = Array("\(key)=\(txt[key]!)".utf8.prefix(255))
            text += [UInt8(entry.count)] + entry
        }
        if text.isEmpty { text = [0] }
        func record(_ owner: [String], _ type: UInt16, _ rdata: [UInt8], unique: Bool) -> [UInt8] {
            let klass: UInt16 = unique ? 0x8001 : 0x0001
            return name(owner) + [UInt8(type >> 8), UInt8(type & 0xFF), UInt8(klass >> 8), UInt8(klass & 0xFF),
                                  UInt8(ttl >> 24 & 0xFF), UInt8(ttl >> 16 & 0xFF), UInt8(ttl >> 8 & 0xFF), UInt8(ttl & 0xFF),
                                  UInt8(rdata.count >> 8), UInt8(rdata.count & 0xFF)] + rdata
        }
        var packet: [UInt8] = [0, 0, 0x84, 0x00, 0, 0, 0, 4, 0, 0, 0, 0]
        packet += record(service, Self.ptr, name(full), unique: false)
        packet += record(full, Self.srv, [0, 0, 0, 0, UInt8(port >> 8), UInt8(port & 0xFF)] + name(host), unique: true)
        packet += record(full, Self.txt, text, unique: true)
        packet += record(host, Self.a, octets, unique: true)
        return packet
    }
}

/// Sends the pairing host's announcement straight to another iPhone's
/// address, port 5353, while it pairs (Tools › Devices, an address known or
/// typed): its mDNSResponder takes it while Settings' Developer Mode page is
/// open, so “Pair with iLoader X” shows there even on a Wi-Fi that drops
/// multicast, where the Bonjour advertisement never arrives. As siboot X's
/// `uni-target` way: every second for as long as it pairs, since that
/// mDNSResponder takes a response that didn't come by multicast only within
/// 2 s of the first query of a question it has just opened (the Developer
/// Mode page opening: mDNSResponder's ExpectingUnicastResponseForRecord,
/// SET_QU_IN_FIRST_QUERY), and every 3 s could miss that; a goodbye (TTL 0)
/// twice when it stops.
final class UnicastAnnouncer: @unchecked Sendable {
    private let target: String
    private let packet: [UInt8]
    private let goodbye: [UInt8]
    private let queue = DispatchQueue(label: "iloaderx.mdns.announce")
    private var timer: DispatchSourceTimer?
    private var fd: Int32 = -1
    private var sent = 0
    private var lastError: Int32 = 0
    /// How often it goes out: every second, throughout.
    static let interval: TimeInterval = 1
    static let ttl: UInt32 = 120

    /// Nil when the address or this iPhone's isn't an IPv4 one.
    init?(target: String, instance: String, host: [String], ownIPv4: String, port: UInt16,
          txt: [String: String]) {
        guard DeviceTargets.validIPv4(target),
              let packet = MDNS.announcement(instance: instance, host: host, ipv4: ownIPv4, port: port,
                                             txt: txt, ttl: Self.ttl),
              let goodbye = MDNS.announcement(instance: instance, host: host, ipv4: ownIPv4, port: port,
                                              txt: txt, ttl: 0)
        else { return nil }
        self.target = target
        self.packet = packet
        self.goodbye = goodbye
    }

    func start() {
        queue.async { [self] in
            guard timer == nil else { return }
            #if canImport(Darwin)
            fd = socket(AF_INET, SOCK_DGRAM, 0)
            #else
            fd = socket(AF_INET, Int32(SOCK_DGRAM.rawValue), 0)
            #endif
            guard fd >= 0 else { return }
            let timer = DispatchSource.makeTimerSource(queue: queue)
            timer.setEventHandler { [weak self] in self?.tick() }
            timer.schedule(deadline: .now(), repeating: Self.interval)
            self.timer = timer
            timer.resume()
        }
    }

    /// Sends the goodbye and closes. Waits for it, so a new run's
    /// announcement can't go out before this one's goodbye. How many went
    /// out, and the last send's errno (0 when none failed).
    @discardableResult
    func stop() -> (sent: Int, error: Int32) {
        queue.sync { [self] in
            timer?.cancel()
            timer = nil
            if fd >= 0 {
                send(goodbye)
                send(goodbye)
                close(fd)
                fd = -1
            }
            return (sent, lastError)
        }
    }

    private func tick() {
        send(packet)
    }

    private func send(_ bytes: [UInt8]) {
        var remote = sockaddr_in()
        #if canImport(Darwin)
        remote.sin_len = UInt8(MemoryLayout<sockaddr_in>.size)
        #endif
        remote.sin_family = sa_family_t(AF_INET)
        remote.sin_port = MDNS.port.bigEndian
        guard inet_pton(AF_INET, target, &remote.sin_addr) == 1 else { return }
        let result = withUnsafePointer(to: &remote) { pointer in
            pointer.withMemoryRebound(to: sockaddr.self, capacity: 1) { to in
                bytes.withUnsafeBytes {
                    sendto(fd, $0.baseAddress, bytes.count, 0, to, socklen_t(MemoryLayout<sockaddr_in>.size))
                }
            }
        }
        if result < 0 { lastError = errno } else { sent += 1 }
    }
}
