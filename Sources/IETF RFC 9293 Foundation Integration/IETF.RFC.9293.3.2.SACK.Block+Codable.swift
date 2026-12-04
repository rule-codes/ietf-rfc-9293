public import IETF_RFC_9293

extension IETF.RFC.`9293`.`3`.`2`.SACK.Block: Encodable, Decodable {

    public enum CodingKeys: String, CodingKey {
        case leftEdge
        case rightEdge
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.init(
            leftEdge: try container.decode(IETF.RFC.`9293`.SequenceNumber.self, forKey: .leftEdge),
            rightEdge: try container.decode(IETF.RFC.`9293`.SequenceNumber.self, forKey: .rightEdge)
        )
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(leftEdge, forKey: .leftEdge)
        try container.encode(rightEdge, forKey: .rightEdge)
    }
}
