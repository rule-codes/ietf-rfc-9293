import Byte
import IETF_RFC_9293
import Testing

@Suite
struct `IETF.RFC.9293.3.2.Option Tests` {

    @Test
    func `each option knows the kind number that introduces it`() {
        #expect(IETF.RFC.`9293`.`3`.`2`.Option.endOfOptionList.kind == 0)
        #expect(IETF.RFC.`9293`.`3`.`2`.Option.noOperation.kind == 1)
        #expect(IETF.RFC.`9293`.`3`.`2`.Option.maximumSegmentSize(1460).kind == 2)
        #expect(IETF.RFC.`9293`.`3`.`2`.Option.windowScale(7).kind == 3)
        #expect(IETF.RFC.`9293`.`3`.`2`.Option.sackPermitted.kind == 4)
        #expect(IETF.RFC.`9293`.`3`.`2`.Option.timestamps(value: 1, echoReply: 2).kind == 8)
    }

    @Test
    func `each option knows how many octets it occupies`() {
        #expect(IETF.RFC.`9293`.`3`.`2`.Option.endOfOptionList.length == 1)
        #expect(IETF.RFC.`9293`.`3`.`2`.Option.noOperation.length == 1)
        #expect(IETF.RFC.`9293`.`3`.`2`.Option.maximumSegmentSize(1460).length == 4)
        #expect(IETF.RFC.`9293`.`3`.`2`.Option.windowScale(7).length == 3)
        #expect(IETF.RFC.`9293`.`3`.`2`.Option.sackPermitted.length == 2)
        #expect(IETF.RFC.`9293`.`3`.`2`.Option.timestamps(value: 1, echoReply: 2).length == 10)
    }

    @Test
    func `a selective acknowledgment grows by eight octets for every block`() {
        let block = IETF.RFC.`9293`.`3`.`2`.SACK.Block(
            leftEdge: .init(rawValue: 1000),
            rightEdge: .init(rawValue: 2000)
        )

        #expect(IETF.RFC.`9293`.`3`.`2`.Option.sack([]).length == 2)
        #expect(IETF.RFC.`9293`.`3`.`2`.Option.sack([block]).length == 10)
        #expect(IETF.RFC.`9293`.`3`.`2`.Option.sack([block, block]).length == 18)
    }

    @Test
    func `an unrecognized option keeps its kind and its payload`() {
        let option = IETF.RFC.`9293`.`3`.`2`.Option.unknown(
            kind: 99,
            data: [Byte(bitPattern: 0xAA), Byte(bitPattern: 0xBB)]
        )

        #expect(option.kind == 99)
        #expect(option.length == 4)
        #expect(option.description == "OPT(99)")
    }

    @Test
    func `a selective acknowledgment is of kind five`() {
        #expect(IETF.RFC.`9293`.`3`.`2`.Option.sack([]).kind == 5)
    }

    @Test
    func `each option reads back by its short name and its values`() {
        let blocks: [IETF.RFC.`9293`.`3`.`2`.SACK.Block] = [
            .init(leftEdge: .init(rawValue: 1), rightEdge: .init(rawValue: 5)),
            .init(leftEdge: .init(rawValue: 7), rightEdge: .init(rawValue: 9)),
        ]

        #expect(IETF.RFC.`9293`.`3`.`2`.Option.endOfOptionList.description == "EOL")
        #expect(IETF.RFC.`9293`.`3`.`2`.Option.noOperation.description == "NOP")
        #expect(IETF.RFC.`9293`.`3`.`2`.Option.maximumSegmentSize(1460).description == "MSS=1460")
        #expect(IETF.RFC.`9293`.`3`.`2`.Option.windowScale(7).description == "WS=7")
        #expect(IETF.RFC.`9293`.`3`.`2`.Option.sackPermitted.description == "SACK-OK")
        #expect(IETF.RFC.`9293`.`3`.`2`.Option.sack(blocks).description == "SACK[1-5,7-9]")
        #expect(IETF.RFC.`9293`.`3`.`2`.Option.timestamps(value: 1, echoReply: 2).description == "TS=1/2")
    }

    @Test
    func `each error says what is wrong with the option`() {
        #expect(IETF.RFC.`9293`.`3`.`2`.Option.Error.insufficientBytes.description == "Not enough bytes to read a TCP option")
        #expect(IETF.RFC.`9293`.`3`.`2`.Option.Error.invalidLength.description == "Invalid option length")
    }
}
