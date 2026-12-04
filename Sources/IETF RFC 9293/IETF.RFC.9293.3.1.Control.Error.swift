extension IETF.RFC.`9293`.`3`.`1`.Control {

    public enum Error: Swift::Error, Sendable, Equatable {
        case insufficientBytes
    }
}

extension IETF.RFC.`9293`.`3`.`1`.Control.Error: CustomStringConvertible {
    public var description: String {
        switch self {
        case .insufficientBytes:
            return "Control bits require 1 byte"
        }
    }
}
