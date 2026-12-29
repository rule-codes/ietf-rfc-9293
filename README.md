# ietf-rfc-9293

An independent implementation of IETF RFC 9293. Not affiliated with, endorsed by or certified by the IETF.

Use this package when you read or write TCP segments, or keep the bookkeeping of a TCP connection, as defined by RFC 9293.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/ietf-rfc-9293", branch: "main")`
- `.product(name: "IETF RFC 9293", package: "ietf-rfc-9293")`
- `.product(name: "IETF RFC 9293 Standard Library Integration", package: "ietf-rfc-9293")`
- `.product(name: "IETF RFC 9293 Foundation Integration", package: "ietf-rfc-9293")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `IETF RFC 9293` (library)
- `IETF RFC 9293 Standard Library Integration` (library)
- `IETF RFC 9293 Foundation Integration` (library)

## Traits

- `Coder`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### IETF_RFC_9293

- `IETF.RFC.9293` (enum)
- `IETF.RFC.9293.3` (enum)
- `IETF.RFC.9293.3.1` (enum)
- `IETF.RFC.9293.3.1.Control` (struct)
- `IETF.RFC.9293.3.1.Control.Coder` (struct)
- `IETF.RFC.9293.3.1.Control.Coder.Failure` (typealias)
- `IETF.RFC.9293.3.1.Control.Coder.Output` (typealias)
- `IETF.RFC.9293.3.1.Control.Error` (enum)
- `IETF.RFC.9293.3.1.DataOffset` (struct)
- `IETF.RFC.9293.3.1.DataOffset.Coder` (struct)
- `IETF.RFC.9293.3.1.DataOffset.Coder.Failure` (typealias)
- `IETF.RFC.9293.3.1.DataOffset.Coder.Output` (typealias)
- `IETF.RFC.9293.3.1.DataOffset.Error` (enum)
- `IETF.RFC.9293.3.1.Header` (struct)
- `IETF.RFC.9293.3.1.Header.Coder` (struct)
- `IETF.RFC.9293.3.1.Header.Coder.Failure` (typealias)
- `IETF.RFC.9293.3.1.Header.Coder.Output` (typealias)
- `IETF.RFC.9293.3.1.Header.Error` (enum)
- `IETF.RFC.9293.3.2` (enum)
- `IETF.RFC.9293.3.2.Option` (enum)
- `IETF.RFC.9293.3.2.Option.Coder` (struct)
- `IETF.RFC.9293.3.2.Option.Coder.Failure` (typealias)
- `IETF.RFC.9293.3.2.Option.Coder.Output` (typealias)
- `IETF.RFC.9293.3.2.Option.Error` (enum)
- `IETF.RFC.9293.3.2.Option.Kind` (enum)
- `IETF.RFC.9293.3.2.SACK` (enum)
- `IETF.RFC.9293.3.2.SACK.Block` (struct)
- `IETF.RFC.9293.3.3` (enum)
- `IETF.RFC.9293.3.3.Receive` (enum)
- `IETF.RFC.9293.3.3.Receive.Variables` (struct)
- `IETF.RFC.9293.3.3.Send` (enum)
- `IETF.RFC.9293.3.3.Send.Variables` (struct)
- `IETF.RFC.9293.3.3.State` (enum)
- `IETF.RFC.9293.Port` (typealias)
- `IETF.RFC.9293.Segment` (struct)
- `IETF.RFC.9293.Segment.Coder` (struct)
- `IETF.RFC.9293.Segment.Coder.Failure` (typealias)
- `IETF.RFC.9293.Segment.Coder.Output` (typealias)
- `IETF.RFC.9293.Segment.Error` (enum)
- `IETF.RFC.9293.SequenceNumber` (struct)
- `IETF.RFC.9293.SequenceNumber.Coder` (struct)
- `IETF.RFC.9293.SequenceNumber.Coder.Failure` (typealias)
- `IETF.RFC.9293.SequenceNumber.Coder.Output` (typealias)
- `IETF.RFC.9293.SequenceNumber.Error` (enum)
- `IETF.RFC.9293.TCB` (struct)
- `IETF.RFC.9293.TCB.Connection` (struct)
- `IETF.RFC.9293.TCB.Socket` (struct)

### IETF_RFC_9293_Foundation_Integration

- `IETF.RFC.9293.3.2.SACK.Block.CodingKeys` (enum)
