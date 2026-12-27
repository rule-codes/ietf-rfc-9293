import IETF_RFC_791
import IETF_RFC_791_Standard_Library_Integration
import IETF_RFC_9293
import Testing

@Suite
struct `IETF.RFC.9293.TCB Tests` {

    @Test
    func `a socket pairs an address with a port`() {
        let socket = IETF.RFC.`9293`.TCB.Socket(
            address: IETF.RFC.`791`.IPv4.Address(192, 168, 1, 1),
            port: 8080
        )

        #expect(socket.port.rawValue == 8080)
        #expect(socket.description == "192.168.1.1:8080")
    }

    @Test
    func `a control block reports what its state allows`() {
        let block = IETF.RFC.`9293`.TCB(
            local: .init(address: IETF.RFC.`791`.IPv4.Address(192, 168, 1, 1), port: 8080),
            remote: .init(address: IETF.RFC.`791`.IPv4.Address(192, 168, 1, 2), port: .http),
            state: .established,
            send: .init(iss: .init(rawValue: 1000)),
            receive: nil
        )

        #expect(block.isSynchronized)
        #expect(block.canSend)
        #expect(block.canReceive)
    }

    @Test
    func `the effective maximum segment size is the smaller of the two`() {
        let block = IETF.RFC.`9293`.TCB(
            local: .init(address: IETF.RFC.`791`.IPv4.Address(10, 0, 0, 1), port: 8080),
            remote: .init(address: IETF.RFC.`791`.IPv4.Address(10, 0, 0, 2), port: .https),
            state: .established,
            send: .init(iss: .init(rawValue: 1)),
            receive: nil,
            sendMSS: 1460,
            receiveMSS: 536
        )

        #expect(block.effectiveMSS == 536)
        #expect(block.connectionTuple.local == block.local)
    }

    @Test
    func `a control block describes both ends and both windows`() {
        let block = IETF.RFC.`9293`.TCB(
            local: .init(address: IETF.RFC.`791`.IPv4.Address(10, 0, 0, 1), port: 8080),
            remote: .init(address: IETF.RFC.`791`.IPv4.Address(10, 0, 0, 2), port: .https),
            state: .established,
            send: .init(iss: .init(rawValue: 1)),
            receive: .init(irs: .init(rawValue: 5), windowSize: 9)
        )

        #expect(block.description == "TCB[ESTABLISHED] 8080→443 SND(UNA=1 NXT=2 WND=0 ISS=1) RCV(NXT=6 WND=9 IRS=5)")
    }

    @Test
    func `a listening control block neither sends nor receives`() {
        let block = IETF.RFC.`9293`.TCB(
            local: .init(address: IETF.RFC.`791`.IPv4.Address(10, 0, 0, 1), port: 8080),
            remote: .init(address: IETF.RFC.`791`.IPv4.Address(10, 0, 0, 2), port: .https),
            state: .listen,
            send: .init(iss: .init(rawValue: 1)),
            receive: nil
        )

        #expect(!block.isSynchronized)
        #expect(!block.canSend)
        #expect(!block.canReceive)
        #expect(block.connectionTuple == IETF.RFC.`9293`.TCB.Connection(local: block.local, remote: block.remote))
    }
}
