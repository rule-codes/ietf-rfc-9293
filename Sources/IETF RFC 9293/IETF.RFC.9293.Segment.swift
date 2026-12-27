public import Byte

extension IETF.RFC.`9293` {

    public struct Segment: Hashable, Sendable {

        public let header: `3`.`1`.Header

        public let data: [Byte]

        private init(__unchecked: Void, header: `3`.`1`.Header, data: [Byte]) {
            self.header = header
            self.data = data
        }

        public init(header: `3`.`1`.Header, data: [Byte]) {
            self.init(__unchecked: (), header: header, data: data)
        }

    }
}

extension IETF.RFC.`9293`.Segment {

    public init(header: IETF.RFC.`9293`.`3`.`1`.Header) {
        self.init(__unchecked: (), header: header, data: [])
    }
}

extension IETF.RFC.`9293`.Segment {

    public var length: Int {
        header.dataOffset.headerLength + data.count
    }

    public var sequenceNumber: IETF.RFC.`9293`.SequenceNumber {
        header.sequenceNumber
    }

    public var nextSequenceNumber: IETF.RFC.`9293`.SequenceNumber {
        header.sequenceNumber + UInt32(truncatingIfNeeded: segmentLength)
    }

    public var segmentLength: Int {
        data.count + (header.flags.contains(.syn) ? 1 : 0) + (header.flags.contains(.fin) ? 1 : 0)
    }
}

extension IETF.RFC.`9293`.Segment: CustomStringConvertible {
    public var description: String {
        "\(header) len=\(data.count)"
    }
}
