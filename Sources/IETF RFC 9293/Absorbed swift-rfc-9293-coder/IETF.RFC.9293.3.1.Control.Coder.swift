#if Coder
    import Binary
    public import Byte
    public import Coder
    public import Cursor
    import Parser
    import Serializer

    extension IETF.RFC.`9293`.`3`.`1`.Control {

        public struct Coder<Input: Cursor.`Protocol`<Byte, Never>, Buffer: RangeReplaceableCollection<Byte>> {

            public init() {}
        }

        public static var coder: Coder<ArraySlice<Byte>, [Byte]> { .init() }
    }

    extension IETF.RFC.`9293`.`3`.`1`.Control.Coder: Coding {

        public typealias Output = IETF.RFC.`9293`.`3`.`1`.Control

        public typealias Failure = IETF.RFC.`9293`.`3`.`1`.Control.Error

        public borrowing func parse(_ input: inout Input) throws(Failure) -> Output {
            guard let byte = input.next() else {
                throw .insufficientBytes
            }
            return IETF.RFC.`9293`.`3`.`1`.Control(rawValue: byte.bitPattern)
        }

        public borrowing func serialize(_ output: Output, into buffer: inout Buffer) throws(Failure) {
            IETF.RFC.`9293`.`3`.`1`.Control.serialize(output, into: &buffer)
        }
    }
#endif
