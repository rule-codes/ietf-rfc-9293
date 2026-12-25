public import IETF_RFC_791

extension IETF.RFC.`9293` {

    public struct TCB: Sendable {

        public let local: Socket

        public let remote: Socket

        public var state: `3`.`3`.State

        public var send: `3`.`3`.Send.Variables

        public var receive: `3`.`3`.Receive.Variables?

        public var sendMSS: UInt16

        public var receiveMSS: UInt16

        public init(
            local: Socket,
            remote: Socket,
            state: `3`.`3`.State,
            send: `3`.`3`.Send.Variables,
            receive: `3`.`3`.Receive.Variables?,
            sendMSS: UInt16 = IETF.RFC.`9293`.defaultMSSIPv4,
            receiveMSS: UInt16 = IETF.RFC.`9293`.defaultMSSIPv4
        ) {
            self.local = local
            self.remote = remote
            self.state = state
            self.send = send
            self.receive = receive
            self.sendMSS = sendMSS
            self.receiveMSS = receiveMSS
        }
    }
}

extension IETF.RFC.`9293`.TCB {

    public var connectionTuple: Connection {
        Connection(local: local, remote: remote)
    }
}

extension IETF.RFC.`9293`.TCB {

    public var isSynchronized: Bool {
        state.isSynchronized
    }

    public var canSend: Bool {
        state.canSendData
    }

    public var canReceive: Bool {
        state.canReceiveData
    }

    public var effectiveMSS: UInt16 {
        min(sendMSS, receiveMSS)
    }
}

extension IETF.RFC.`9293`.TCB: CustomStringConvertible {
    public var description: String {
        var description = "TCB[\(state)] \(local.port)→\(remote.port) \(send) "
        if let receive {
            receive.write(to: &description)
        } else {
            description.write("RCV(--)")
        }
        return description
    }
}

extension IETF.RFC.`9293`.TCB: Swift.Equatable {}
extension IETF.RFC.`9293`.TCB: Swift.Hashable {}
