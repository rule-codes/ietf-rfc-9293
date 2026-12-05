public import IETF_RFC_791

extension IETF.RFC.`9293`.TCB {

    public struct Socket: Hashable, Sendable {

        public let address: IETF.RFC.`791`.IPv4.Address

        public let port: IETF.RFC.`9293`.Port

        public init(address: IETF.RFC.`791`.IPv4.Address, port: IETF.RFC.`9293`.Port) {
            self.address = address
            self.port = port
        }
    }
}

extension IETF.RFC.`9293`.TCB.Socket: CustomStringConvertible {
    public var description: String {
        "\(address):\(port)"
    }
}
