#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import JSON
    import Testing
    import Xero_Webhooks_Types

    extension Allocations {
        static let sample: [Byte] = "1".utf8.map(Byte.init(bitPattern:))

        @Test
        func `Alternatives of a text`() {
            let alternatives = Xero.Webhooks.Alternatives<Bool>(read: { _ in true }, write: { _ throws(JSON.Error) in JSON.null })
            Self.record("Xero.Webhooks.Alternatives.parse(_:)", expected: 0) {
                do throws(JSON.Error) {
                    let bytes = Self.sample
                    let span = bytes.span
                    var input = JSON.Span.Stream(span)
                    Benchmark.consume(try alternatives.parse(&input))
                } catch {}
            }
        }
    }
#endif
