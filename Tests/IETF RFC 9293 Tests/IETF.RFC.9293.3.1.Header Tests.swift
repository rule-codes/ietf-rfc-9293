import Byte
import IETF_RFC_9293
import Testing

@Suite
struct `IETF.RFC.9293.3.1.Header Tests` {

    @Test
    func `a header without options is five words long`() {
        let header = IETF.RFC.`9293`.`3`.`1`.Header(
            sourcePort: 8080,
            destinationPort: .http,
            sequenceNumber: .init(rawValue: 12345),
            acknowledgmentNumber: .init(rawValue: 0),
            flags: [.syn],
            window: 65535,
            checksum: 0,
            urgentPointer: 0
        )

        #expect(header.sourcePort.rawValue == 8080)
        #expect(header.destinationPort == .http)
        #expect(header.flags.contains(.syn))
        #expect(header.dataOffset == .minimum)
        #expect(header.options.isEmpty)
    }

    @Test
    func `a header carries its options beside the data offset that measures them`() throws {
        let header = try IETF.RFC.`9293`.`3`.`1`.Header(
            sourcePort: 8080,
            destinationPort: .http,
            sequenceNumber: .init(rawValue: 12345),
            acknowledgmentNumber: .init(rawValue: 0),
            flags: [.syn],
            window: 65535,
            checksum: 0,
            urgentPointer: 0,
            options: [
                Byte(bitPattern: 0x02),
                Byte(bitPattern: 0x04),
                Byte(bitPattern: 0x05),
                Byte(bitPattern: 0xB4),
            ]
        )

        #expect(header.dataOffset.headerLength == 24)
        #expect(header.dataOffset.optionsLength == 4)
        #expect(header.options.count == 4)
    }

    @Test
    func `a header pads its options to a whole word`() throws {
        let header = try IETF.RFC.`9293`.`3`.`1`.Header(
            sourcePort: 8080,
            destinationPort: .http,
            sequenceNumber: .init(rawValue: 12345),
            acknowledgmentNumber: .init(rawValue: 0),
            flags: [.syn],
            window: 65535,
            checksum: 0,
            urgentPointer: 0,
            options: [
                Byte(bitPattern: 0x01),
                Byte(bitPattern: 0x03),
                Byte(bitPattern: 0x03),
                Byte(bitPattern: 0x07),
                Byte(bitPattern: 0x01),
            ]
        )

        #expect(header.dataOffset == (try .init(rawValue: 7)))
        #expect(header.options.count == header.dataOffset.optionsLength)
        #expect(header.options.suffix(3) == [Byte(bitPattern: 0), Byte(bitPattern: 0), Byte(bitPattern: 0)])
    }

    @Test
    func `a header rejects options longer than ten words`() {
        #expect(throws: IETF.RFC.`9293`.`3`.`1`.Header.Error.optionsTooLong) {
            try IETF.RFC.`9293`.`3`.`1`.Header(
                sourcePort: 8080,
                destinationPort: .http,
                sequenceNumber: .init(rawValue: 12345),
                acknowledgmentNumber: .init(rawValue: 0),
                flags: [.syn],
                window: 65535,
                checksum: 0,
                urgentPointer: 0,
                options: [Byte](repeating: Byte(bitPattern: 0x01), count: 41)
            )
        }
    }

    @Test
    func `a header reads back as the connection it describes`() {
        let header = IETF.RFC.`9293`.`3`.`1`.Header(
            sourcePort: 12345,
            destinationPort: .https,
            sequenceNumber: .init(rawValue: 1000),
            acknowledgmentNumber: .init(rawValue: 2000),
            flags: .synAck,
            window: 32768,
            checksum: 0,
            urgentPointer: 0
        )

        #expect(header.description == "TCP 12345 → 443 [ACK|SYN] seq=1000 ack=2000 win=32768")
    }

    @Test(arguments: 0...40)
    func `options up to ten words are kept and padded with zeros to a whole word`(_ count: Int) throws {
        let options = [Byte](repeating: Byte(bitPattern: 0x01), count: count)
        let header = try IETF.RFC.`9293`.`3`.`1`.Header(
            sourcePort: 8080,
            destinationPort: .http,
            sequenceNumber: .init(rawValue: 12345),
            acknowledgmentNumber: .init(rawValue: 0),
            flags: [.syn],
            window: 65535,
            checksum: 0,
            urgentPointer: 0,
            options: options
        )

        let padding = [0, 3, 2, 1][count % 4]
        #expect(header.options == options + [Byte](repeating: Byte(bitPattern: 0), count: padding))
        #expect(header.dataOffset.optionsLength == count + padding)
    }

    @Test
    func `options too long for any header length are rejected`() {
        #expect(throws: IETF.RFC.`9293`.`3`.`1`.Header.Error.optionsTooLong) {
            try IETF.RFC.`9293`.`3`.`1`.Header(
                sourcePort: 8080,
                destinationPort: .http,
                sequenceNumber: .init(rawValue: 12345),
                acknowledgmentNumber: .init(rawValue: 0),
                flags: [.syn],
                window: 65535,
                checksum: 0,
                urgentPointer: 0,
                options: [Byte](repeating: Byte(bitPattern: 0x01), count: 256)
            )
        }
    }

    @Test
    func `each error says which rule the header breaks`() {
        #expect(IETF.RFC.`9293`.`3`.`1`.Header.Error.insufficientBytes.description == "TCP header requires at least 20 bytes")
        #expect(IETF.RFC.`9293`.`3`.`1`.Header.Error.dataOffsetTooSmall.description == "Data offset must be at least 5 (20 bytes)")
        #expect(IETF.RFC.`9293`.`3`.`1`.Header.Error.optionsTooLong.description == "TCP options cannot exceed 40 bytes")
    }
}
