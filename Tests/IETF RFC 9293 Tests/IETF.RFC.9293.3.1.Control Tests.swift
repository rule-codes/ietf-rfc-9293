import IETF_RFC_9293
import Testing

@Suite
struct `IETF.RFC.9293.3.1.Control Tests` {

    @Test
    func `each control flag names one bit of the control field`() {
        #expect(IETF.RFC.`9293`.`3`.`1`.Control.fin.rawValue == 0x01)
        #expect(IETF.RFC.`9293`.`3`.`1`.Control.syn.rawValue == 0x02)
        #expect(IETF.RFC.`9293`.`3`.`1`.Control.rst.rawValue == 0x04)
        #expect(IETF.RFC.`9293`.`3`.`1`.Control.psh.rawValue == 0x08)
        #expect(IETF.RFC.`9293`.`3`.`1`.Control.ack.rawValue == 0x10)
        #expect(IETF.RFC.`9293`.`3`.`1`.Control.urg.rawValue == 0x20)
        #expect(IETF.RFC.`9293`.`3`.`1`.Control.ece.rawValue == 0x40)
        #expect(IETF.RFC.`9293`.`3`.`1`.Control.cwr.rawValue == 0x80)
    }

    @Test
    func `flags combine into one control field`() {
        let synAck: IETF.RFC.`9293`.`3`.`1`.Control = [.syn, .ack]
        #expect(synAck.contains(.syn))
        #expect(synAck.contains(.ack))
        #expect(!synAck.contains(.fin))
        #expect(synAck.rawValue == 0x12)
    }

    @Test
    func `the handshake combinations are named`() {
        #expect(IETF.RFC.`9293`.`3`.`1`.Control.synAck == [.syn, .ack])
        #expect(IETF.RFC.`9293`.`3`.`1`.Control.finAck == [.fin, .ack])
        #expect(IETF.RFC.`9293`.`3`.`1`.Control.none.isEmpty)
    }

    @Test
    func `flags read back in header order`() {
        let flags: IETF.RFC.`9293`.`3`.`1`.Control = [.syn, .ack]
        #expect(flags.description == "ACK|SYN")
        #expect(IETF.RFC.`9293`.`3`.`1`.Control.none.description == "none")
    }

    @Test
    func `every flag reads back by name from the highest bit down`() {
        #expect(IETF.RFC.`9293`.`3`.`1`.Control(rawValue: 0xFF).description == "CWR|ECE|URG|ACK|PSH|RST|SYN|FIN")
    }

    @Test
    func `an error says how many octets the control field needs`() {
        #expect(IETF.RFC.`9293`.`3`.`1`.Control.Error.insufficientBytes.description == "Control bits require 1 byte")
    }
}
