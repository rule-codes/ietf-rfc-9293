import Product_Macro

extension IETF.RFC.`9293`.`3`.`3`.Send {

    @Memberwise
    public struct Variables: Hashable, Sendable {

        public var una: IETF.RFC.`9293`.SequenceNumber

        public var nxt: IETF.RFC.`9293`.SequenceNumber

        public var wnd: UInt16

        public var up: IETF.RFC.`9293`.SequenceNumber

        public var wl1: IETF.RFC.`9293`.SequenceNumber

        public var wl2: IETF.RFC.`9293`.SequenceNumber

        public let iss: IETF.RFC.`9293`.SequenceNumber

        public init(iss: IETF.RFC.`9293`.SequenceNumber) {
            self.una = iss
            self.nxt = iss + 1
            self.wnd = 0
            self.up = iss
            self.wl1 = iss
            self.wl2 = iss
            self.iss = iss
        }
    }
}

extension IETF.RFC.`9293`.`3`.`3`.Send.Variables {

    public var windowEnd: IETF.RFC.`9293`.SequenceNumber {
        una + UInt32(wnd)
    }

    public var usableWindow: UInt32 {
        nxt < windowEnd ? windowEnd - nxt : 0
    }

    public var isWindowFull: Bool {
        nxt >= windowEnd
    }

    public var flightSize: UInt32 {
        nxt - una
    }
}

extension IETF.RFC.`9293`.`3`.`3`.Send.Variables: TextOutputStreamable {
    public func write(to target: inout some TextOutputStream) {
        target.write("SND(UNA=")
        target.write(una.description)
        target.write(" NXT=")
        target.write(nxt.description)
        target.write(" WND=")
        target.write(wnd.description)
        target.write(" ISS=")
        target.write(iss.description)
        target.write(")")
    }
}

extension IETF.RFC.`9293`.`3`.`3`.Send.Variables: CustomStringConvertible {
    public var description: String {
        var description = ""
        write(to: &description)
        return description
    }
}
