public import Byte

extension IETF.RFC.`9293`.`3`.`1` {

    public struct Header: Hashable, Sendable {

        public let sourcePort: IETF.RFC.`9293`.Port

        public let destinationPort: IETF.RFC.`9293`.Port

        public let sequenceNumber: IETF.RFC.`9293`.SequenceNumber

        public let acknowledgmentNumber: IETF.RFC.`9293`.SequenceNumber

        public let dataOffset: DataOffset

        public let flags: Control

        public let window: UInt16

        public let checksum: UInt16

        public let urgentPointer: UInt16

        public let options: [Byte]

        private init(
            __unchecked: Void,
            sourcePort: IETF.RFC.`9293`.Port,
            destinationPort: IETF.RFC.`9293`.Port,
            sequenceNumber: IETF.RFC.`9293`.SequenceNumber,
            acknowledgmentNumber: IETF.RFC.`9293`.SequenceNumber,
            dataOffset: DataOffset,
            flags: Control,
            window: UInt16,
            checksum: UInt16,
            urgentPointer: UInt16,
            options: [Byte]
        ) {
            self.sourcePort = sourcePort
            self.destinationPort = destinationPort
            self.sequenceNumber = sequenceNumber
            self.acknowledgmentNumber = acknowledgmentNumber
            self.dataOffset = dataOffset
            self.flags = flags
            self.window = window
            self.checksum = checksum
            self.urgentPointer = urgentPointer
            self.options = options
        }

        public init(
            sourcePort: IETF.RFC.`9293`.Port,
            destinationPort: IETF.RFC.`9293`.Port,
            sequenceNumber: IETF.RFC.`9293`.SequenceNumber,
            acknowledgmentNumber: IETF.RFC.`9293`.SequenceNumber,
            flags: Control,
            window: UInt16,
            checksum: UInt16,
            urgentPointer: UInt16,
            options: [Byte]
        ) throws(Error) {
            var padded = options
            let padding = (4 - options.count % 4) % 4
            if padding > 0 {
                padded.append(contentsOf: repeatElement(Byte(bitPattern: 0), count: padding))
            }
            let dataOffset: DataOffset
            do throws(DataOffset.Error) {
                guard let headerLength = UInt8(exactly: 20 + padded.count) else { throw .valueTooLarge }
                dataOffset = try .fromHeaderLength(headerLength)
            } catch {
                throw .optionsTooLong
            }
            self.init(
                __unchecked: (),
                sourcePort: sourcePort,
                destinationPort: destinationPort,
                sequenceNumber: sequenceNumber,
                acknowledgmentNumber: acknowledgmentNumber,
                dataOffset: dataOffset,
                flags: flags,
                window: window,
                checksum: checksum,
                urgentPointer: urgentPointer,
                options: padded
            )
        }

    }
}

extension IETF.RFC.`9293`.`3`.`1`.Header {

    public init(
        sourcePort: IETF.RFC.`9293`.Port,
        destinationPort: IETF.RFC.`9293`.Port,
        sequenceNumber: IETF.RFC.`9293`.SequenceNumber,
        acknowledgmentNumber: IETF.RFC.`9293`.SequenceNumber,
        flags: IETF.RFC.`9293`.`3`.`1`.Control,
        window: UInt16,
        checksum: UInt16,
        urgentPointer: UInt16
    ) {
        self.init(
            __unchecked: (),
            sourcePort: sourcePort,
            destinationPort: destinationPort,
            sequenceNumber: sequenceNumber,
            acknowledgmentNumber: acknowledgmentNumber,
            dataOffset: .minimum,
            flags: flags,
            window: window,
            checksum: checksum,
            urgentPointer: urgentPointer,
            options: []
        )
    }
}

extension IETF.RFC.`9293`.`3`.`1`.Header: CustomStringConvertible {
    public var description: String {
        "TCP \(sourcePort) → \(destinationPort) [\(flags)] seq=\(sequenceNumber) ack=\(acknowledgmentNumber) win=\(window)"
    }
}
