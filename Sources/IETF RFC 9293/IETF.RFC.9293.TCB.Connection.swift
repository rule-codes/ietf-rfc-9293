extension IETF.RFC.`9293`.TCB {

    public struct Connection: Hashable, Sendable {
        public let local: Socket
        public let remote: Socket

        public init(local: Socket, remote: Socket) {
            self.local = local
            self.remote = remote
        }
    }
}
