extension IETF.RFC.`9293`.`3`.`2`.Option {

    public enum Kind: UInt8, Hashable, Sendable {
        case endOfOptionList = 0
        case noOperation = 1
        case maximumSegmentSize = 2
        case windowScale = 3
        case sackPermitted = 4
        case sack = 5
        case timestamps = 8
    }
}
