#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Binary
    import Coder
    import IETF_RFC_791
    import IETF_RFC_9293
    import Parser
    import Testing

    extension Allocations {
        static let header = IETF.RFC.`9293`.`3`.`1`.Header(
            sourcePort: .ftpData,
            destinationPort: .ftpData,
            sequenceNumber: IETF.RFC.`9293`.SequenceNumber(rawValue: 1),
            acknowledgmentNumber: IETF.RFC.`9293`.SequenceNumber(rawValue: 1),
            flags: .fin,
            window: 1,
            checksum: 1,
            urgentPointer: 1
        )

        static let segment = IETF.RFC.`9293`.Segment(header: Self.header, data: [Byte(bitPattern: 1)])

        static let options: [Byte] = [Byte(bitPattern: 1)]

        static let receive = IETF.RFC.`9293`.`3`.`3`.Receive.Variables(
            nxt: IETF.RFC.`9293`.SequenceNumber(rawValue: 1),
            wnd: 1,
            up: IETF.RFC.`9293`.SequenceNumber(rawValue: 1),
            irs: IETF.RFC.`9293`.SequenceNumber(rawValue: 1)
        )

        static let send = IETF.RFC.`9293`.`3`.`3`.Send.Variables(
            una: IETF.RFC.`9293`.SequenceNumber(rawValue: 1),
            nxt: IETF.RFC.`9293`.SequenceNumber(rawValue: 1),
            wnd: 1,
            up: IETF.RFC.`9293`.SequenceNumber(rawValue: 1),
            wl1: IETF.RFC.`9293`.SequenceNumber(rawValue: 1),
            wl2: IETF.RFC.`9293`.SequenceNumber(rawValue: 1),
            iss: IETF.RFC.`9293`.SequenceNumber(rawValue: 1)
        )

        @Test
        func `Header.description builds its message`() {
            Self.record("IETF.RFC.`9293`.`3`.`1`.Header.description", expected: 4) {
                Benchmark.consume(Self.header.description)
            }
        }

        @Test
        func `Segment.description builds its message`() {
            Self.record("IETF.RFC.`9293`.Segment.description", expected: 4) {
                Benchmark.consume(Self.segment.description)
            }
        }

        // CEILING: A description is one string, which grows to the size of its text.
        @Test
        func `Receive.Variables.description builds its message`() {
            Self.record("IETF.RFC.`9293`.`3`.`3`.Receive.Variables.description", expected: 1) {
                Benchmark.consume(Self.receive.description)
            }
        }

        @Test
        func `Send.Variables.description builds its message`() {
            Self.record("IETF.RFC.`9293`.`3`.`3`.Send.Variables.description", expected: 1) {
                Benchmark.consume(Self.send.description)
            }
        }

        // CEILING: Writing into an empty string makes its storage.
        @Test
        func `Receive.Variables.write(to:) writes into the caller's string`() {
            Self.record("IETF.RFC.`9293`.`3`.`3`.Receive.Variables.write(to:)", expected: 1) {
                var text = ""
                Self.receive.write(to: &text)
                Benchmark.consume(text)
            }
        }

        // CEILING: Writing into an empty string makes its storage.
        @Test
        func `Send.Variables.write(to:) writes into the caller's string`() {
            Self.record("IETF.RFC.`9293`.`3`.`3`.Send.Variables.write(to:)", expected: 1) {
                var text = ""
                Self.send.write(to: &text)
                Benchmark.consume(text)
            }
        }

        // CEILING: The one string grows three times to the size of its text; no capacity is counted by hand.
        @Test
        func `TCB.description writes its parts into one string`() {
            let socket = IETF.RFC.`9293`.TCB.Socket(address: .loopback, port: .ftpData)
            let block = IETF.RFC.`9293`.TCB(local: socket, remote: socket, state: .established, send: Self.send, receive: Self.receive)
            Self.record("IETF.RFC.`9293`.TCB.description", expected: 3) {
                Benchmark.consume(block.description)
            }
        }

        @Test
        func `Header.init with options pads the options it keeps`() {
            Self.record("IETF.RFC.`9293`.`3`.`1`.Header.init(sourcePort:destinationPort:sequenceNumber:acknowledgmentNumber:flags:window:checksum:urgentPointer:options:)", expected: 1) {
                do {
                    Benchmark.consume(
                        try IETF.RFC.`9293`.`3`.`1`.Header(
                            sourcePort: .ftpData,
                            destinationPort: .ftpData,
                            sequenceNumber: IETF.RFC.`9293`.SequenceNumber(rawValue: 1),
                            acknowledgmentNumber: IETF.RFC.`9293`.SequenceNumber(rawValue: 1),
                            flags: .fin,
                            window: 1,
                            checksum: 1,
                            urgentPointer: 1,
                            options: Self.options
                        )
                    )
                } catch {}
            }
        }

        @Test
        func `Header.serialize(_:into:) writes into the caller's buffer`() {
            var buffer: [Byte] = []
            buffer.reserveCapacity(128)
            Self.record("IETF.RFC.`9293`.`3`.`1`.Header.serialize(_:into:)", expected: 0) {
                buffer.removeAll(keepingCapacity: true)
                IETF.RFC.`9293`.`3`.`1`.Header.serialize(Self.header, into: &buffer)
                Benchmark.consume(buffer.count)
            }
        }

        @Test
        func `Segment.serialize(_:into:) writes into the caller's buffer`() {
            var buffer: [Byte] = []
            buffer.reserveCapacity(128)
            Self.record("IETF.RFC.`9293`.Segment.serialize(_:into:)", expected: 0) {
                buffer.removeAll(keepingCapacity: true)
                IETF.RFC.`9293`.Segment.serialize(Self.segment, into: &buffer)
                Benchmark.consume(buffer.count)
            }
        }

        @Test
        func `SequenceNumber.serialize(_:into:) writes into the caller's buffer`() {
            var buffer: [Byte] = []
            buffer.reserveCapacity(128)
            Self.record("IETF.RFC.`9293`.SequenceNumber.serialize(_:into:)", expected: 0) {
                buffer.removeAll(keepingCapacity: true)
                IETF.RFC.`9293`.SequenceNumber.serialize(IETF.RFC.`9293`.SequenceNumber(rawValue: 1), into: &buffer)
                Benchmark.consume(buffer.count)
            }
        }

        // CEILING: The options a header keeps are one array.
        @Test
        func `Header.Coder.parse(_:) reads the options into one array`() throws {
            var wire: [Byte] = []
            IETF.RFC.`9293`.`3`.`1`.Header.serialize(
                try IETF.RFC.`9293`.`3`.`1`.Header(
                    sourcePort: .ftpData,
                    destinationPort: .ftpData,
                    sequenceNumber: IETF.RFC.`9293`.SequenceNumber(rawValue: 1),
                    acknowledgmentNumber: IETF.RFC.`9293`.SequenceNumber(rawValue: 1),
                    flags: .fin,
                    window: 1,
                    checksum: 1,
                    urgentPointer: 1,
                    options: [Byte](repeating: Byte(bitPattern: 1), count: 40)
                ),
                into: &wire
            )
            Self.record("IETF.RFC.`9293`.`3`.`1`.Header.Coder.parse(_:)", expected: 1) {
                var input = wire[...]
                do {
                    Benchmark.consume(try IETF.RFC.`9293`.`3`.`1`.Header.coder.parse(&input))
                } catch {}
            }
        }

        // CEILING: The data a segment keeps is one array.
        @Test
        func `Segment.Coder.parse(_:) reads the data into one array`() {
            var wire: [Byte] = []
            IETF.RFC.`9293`.Segment.serialize(Self.segment, into: &wire)
            Self.record("IETF.RFC.`9293`.Segment.Coder.parse(_:)", expected: 1) {
                var input = wire[...]
                do {
                    Benchmark.consume(try IETF.RFC.`9293`.Segment.coder.parse(&input))
                } catch {}
            }
        }
    }
#endif
