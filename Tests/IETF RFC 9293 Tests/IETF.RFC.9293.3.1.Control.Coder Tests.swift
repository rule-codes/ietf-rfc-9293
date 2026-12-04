#if Coder
    import Byte
    import Coder
    import Cursor
    import Parser
    import IETF_RFC_9293
    import Serializer
    import Testing

    @Suite
    struct `IETF.RFC.9293.3.1.Control.Coder Tests` {

        @Test
        func `reads the control field from one octet`() throws {
            var input = bytes(0x12)[...]
            #expect(try IETF.RFC.`9293`.`3`.`1`.Control.coder.parse(&input) == .synAck)
        }

        @Test
        func `writes the control field as one octet`() throws {
            #expect(try IETF.RFC.`9293`.`3`.`1`.Control.coder.serialize(.synAck) == bytes(0x12))
            #expect(try IETF.RFC.`9293`.`3`.`1`.Control.coder.serialize(.none) == bytes(0x00))
        }

        @Test
        func `rejects empty input`() {
            var input = bytes()[...]
            #expect(throws: IETF.RFC.`9293`.`3`.`1`.Control.Error.insufficientBytes) {
                try IETF.RFC.`9293`.`3`.`1`.Control.coder.parse(&input)
            }
        }
    }
#endif
