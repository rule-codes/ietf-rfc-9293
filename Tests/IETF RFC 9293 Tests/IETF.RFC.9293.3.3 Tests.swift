import Byte
import IETF_RFC_791
import IETF_RFC_791_Standard_Library_Integration
import IETF_RFC_9293
import Testing

@Suite
struct `IETF.RFC.9293.3.3 Tests` {

    @Test
    func `send variables start one past the initial send sequence`() {
        let send = IETF.RFC.`9293`.`3`.`3`.Send.Variables(iss: .init(rawValue: 1000))

        #expect(send.una == .init(rawValue: 1000))
        #expect(send.nxt == .init(rawValue: 1001))
        #expect(send.flightSize == 1)
        #expect(send.description == "SND(UNA=1000 NXT=1001 WND=0 ISS=1000)")
    }

    @Test
    func `the usable send window is what the window leaves unsent`() {
        var send = IETF.RFC.`9293`.`3`.`3`.Send.Variables(iss: .init(rawValue: 1000))
        send.wnd = 100

        #expect(send.windowEnd == .init(rawValue: 1100))
        #expect(send.usableWindow == 99)
        #expect(!send.isWindowFull)
    }

    @Test
    func `receive variables start one past the initial receive sequence`() {
        let receive = IETF.RFC.`9293`.`3`.`3`.Receive.Variables(
            irs: .init(rawValue: 500),
            windowSize: 100
        )

        #expect(receive.nxt == .init(rawValue: 501))
        #expect(receive.windowEnd == .init(rawValue: 601))
        #expect(receive.isInWindow(.init(rawValue: 550)))
        #expect(!receive.isInWindow(.init(rawValue: 700)))
        #expect(receive.description == "RCV(NXT=501 WND=100 IRS=500)")
    }

    @Test
    func `the usable send window is zero once everything the window allows is sent`() {
        var send = IETF.RFC.`9293`.`3`.`3`.Send.Variables(iss: .init(rawValue: 1000))
        send.wnd = 100
        send.nxt = .init(rawValue: 1100)

        #expect(send.usableWindow == 0)
        #expect(send.isWindowFull)

        send.nxt = .init(rawValue: 1150)

        #expect(send.usableWindow == 0)
        #expect(send.isWindowFull)
    }

    @Test
    func `the receive window excludes its right edge`() {
        let receive = IETF.RFC.`9293`.`3`.`3`.Receive.Variables(
            irs: .init(rawValue: 500),
            windowSize: 100
        )

        #expect(receive.isInWindow(receive.nxt))
        #expect(receive.isInWindow(.init(rawValue: 600)))
        #expect(!receive.isInWindow(receive.windowEnd))
        #expect(!receive.isInWindow(.init(rawValue: 500)))
    }

    @Test
    func `an empty receive window holds no sequence number`() {
        let receive = IETF.RFC.`9293`.`3`.`3`.Receive.Variables(
            irs: .init(rawValue: 500),
            windowSize: 0
        )

        #expect(!receive.isInWindow(receive.nxt))
    }
}

extension `IETF.RFC.9293.3.3 Tests` {
    @Test
    func `variables given field by field describe what was given`() {
        let send = IETF.RFC.`9293`.`3`.`3`.Send.Variables(
            una: .init(rawValue: 1),
            nxt: .init(rawValue: 2),
            wnd: 3,
            up: .init(rawValue: 4),
            wl1: .init(rawValue: 5),
            wl2: .init(rawValue: 6),
            iss: .init(rawValue: 7)
        )
        let receive = IETF.RFC.`9293`.`3`.`3`.Receive.Variables(
            nxt: .init(rawValue: 8),
            wnd: 9,
            up: .init(rawValue: 10),
            irs: .init(rawValue: 11)
        )

        #expect(send.description == "SND(UNA=1 NXT=2 WND=3 ISS=7)")
        #expect(receive.description == "RCV(NXT=8 WND=9 IRS=11)")
    }

    @Test
    func `a data offset, a state and a block without receive variables describe themselves`() throws {
        let offset = try IETF.RFC.`9293`.`3`.`1`.DataOffset(rawValue: 5)
        let block = IETF.RFC.`9293`.TCB(
            local: .init(address: IETF.RFC.`791`.IPv4.Address(10, 0, 0, 1), port: 8080),
            remote: .init(address: IETF.RFC.`791`.IPv4.Address(10, 0, 0, 2), port: .https),
            state: .listen,
            send: .init(iss: .init(rawValue: 1)),
            receive: nil
        )

        #expect(offset.description == "5 (20 bytes)")
        #expect(IETF.RFC.`9293`.`3`.`3`.State.synSent.description == "SYN-SENT")
        #expect(block.description == "TCB[LISTEN] 8080→443 SND(UNA=1 NXT=2 WND=0 ISS=1) RCV(--)")
    }

    @Test
    func `a SACK option and a segment describe their ranges and lengths`() {
        let sack = IETF.RFC.`9293`.`3`.`2`.Option.sack([.init(leftEdge: .init(rawValue: 1), rightEdge: .init(rawValue: 5))])
        let header = IETF.RFC.`9293`.`3`.`1`.Header(
            sourcePort: 8080,
            destinationPort: .http,
            sequenceNumber: .init(rawValue: 1),
            acknowledgmentNumber: .init(rawValue: 0),
            flags: [],
            window: 1,
            checksum: 0,
            urgentPointer: 0
        )
        let segment = IETF.RFC.`9293`.Segment(header: header, data: [Byte(bitPattern: 1)])

        #expect(sack.description == "SACK[1-5]")
        #expect(segment.description == "\(header) len=1")
    }
}
