extension IETF.RFC.`9293`.`3`.`2`.SACK {

    public struct Block: Hashable, Sendable {

        public let leftEdge: IETF.RFC.`9293`.SequenceNumber

        public let rightEdge: IETF.RFC.`9293`.SequenceNumber

        public init(leftEdge: IETF.RFC.`9293`.SequenceNumber, rightEdge: IETF.RFC.`9293`.SequenceNumber) {
            self.leftEdge = leftEdge
            self.rightEdge = rightEdge
        }
    }
}
