#if Coder
    public import Binary
    public import Byte

    extension IETF.RFC.`9293`.`3`.`1`.Control: Binary.Serializable {

        public static func serialize<Buffer: RangeReplaceableCollection>(
            _ flags: Self,
            into buffer: inout Buffer
        ) where Buffer.Element == Byte {
            buffer.append(Byte(flags.rawValue))
        }
    }
#endif
