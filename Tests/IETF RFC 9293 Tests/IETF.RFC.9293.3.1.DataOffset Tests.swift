import IETF_RFC_9293
import Testing

@Suite
struct `IETF.RFC.9293.3.1.DataOffset Tests` {

    @Test
    func `the smallest data offset describes a header with no options`() {
        let offset = IETF.RFC.`9293`.`3`.`1`.DataOffset.minimum
        #expect(offset.rawValue == 5)
        #expect(offset.headerLength == 20)
        #expect(offset.optionsLength == 0)
    }

    @Test
    func `the largest data offset describes forty octets of options`() {
        let offset = IETF.RFC.`9293`.`3`.`1`.DataOffset.maximum
        #expect(offset.rawValue == 15)
        #expect(offset.headerLength == 60)
        #expect(offset.optionsLength == 40)
    }

    @Test
    func `a data offset measures the header in four-octet words`() throws {
        let offset = try IETF.RFC.`9293`.`3`.`1`.DataOffset(rawValue: 8)
        #expect(offset.headerLength == 32)
        #expect(offset.optionsLength == 12)
    }

    @Test
    func `a data offset below five is rejected`() {
        #expect(throws: IETF.RFC.`9293`.`3`.`1`.DataOffset.Error.valueTooSmall) {
            try IETF.RFC.`9293`.`3`.`1`.DataOffset(rawValue: 4)
        }
    }

    @Test
    func `a data offset above fifteen is rejected`() {
        #expect(throws: IETF.RFC.`9293`.`3`.`1`.DataOffset.Error.valueTooLarge) {
            try IETF.RFC.`9293`.`3`.`1`.DataOffset(rawValue: 16)
        }
    }

    @Test
    func `a header length becomes the data offset that measures it`() throws {
        let offset = try IETF.RFC.`9293`.`3`.`1`.DataOffset.fromHeaderLength(28)
        #expect(offset.rawValue == 7)
    }

    @Test
    func `a header length that is not a whole number of words is rejected`() {
        #expect(throws: IETF.RFC.`9293`.`3`.`1`.DataOffset.Error.notAligned) {
            try IETF.RFC.`9293`.`3`.`1`.DataOffset.fromHeaderLength(30)
        }
    }

    @Test(arguments: [(UInt8(20), UInt8(5)), (UInt8(60), UInt8(15))])
    func `the shortest and the longest header length are accepted`(_ length: UInt8, _ words: UInt8) throws {
        #expect(try IETF.RFC.`9293`.`3`.`1`.DataOffset.fromHeaderLength(length).rawValue == words)
        #expect(try IETF.RFC.`9293`.`3`.`1`.DataOffset(rawValue: words).headerLength == Int(length))
    }

    @Test
    func `a header length outside twenty to sixty octets is rejected`() {
        #expect(throws: IETF.RFC.`9293`.`3`.`1`.DataOffset.Error.valueTooSmall) {
            try IETF.RFC.`9293`.`3`.`1`.DataOffset.fromHeaderLength(16)
        }
        #expect(throws: IETF.RFC.`9293`.`3`.`1`.DataOffset.Error.valueTooLarge) {
            try IETF.RFC.`9293`.`3`.`1`.DataOffset.fromHeaderLength(64)
        }
    }

    @Test
    func `each error says which rule the data offset breaks`() {
        #expect(IETF.RFC.`9293`.`3`.`1`.DataOffset.Error.insufficientBytes.description == "Data offset requires 1 byte")
        #expect(IETF.RFC.`9293`.`3`.`1`.DataOffset.Error.valueTooSmall.description == "Data offset must be at least 5 (20 bytes)")
        #expect(IETF.RFC.`9293`.`3`.`1`.DataOffset.Error.valueTooLarge.description == "Data offset cannot exceed 15 (60 bytes)")
        #expect(IETF.RFC.`9293`.`3`.`1`.DataOffset.Error.notAligned.description == "Header length must be a multiple of 4 bytes")
    }
}
