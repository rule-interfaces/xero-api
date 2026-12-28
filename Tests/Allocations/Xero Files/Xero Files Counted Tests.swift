#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import HTTP
    import HTTP_Router
    import HTTP_Router_Interface
    import Testing
    import Xero_Files

    extension Allocations {
        @Test(.timeLimit(.minutes(1)))
        func `A count of associations of no object`() async {
            let api = Xero.Files.API(sending: { _ in
                HTTP.Router.Response(status: .ok, headers: [], content: [Byte(123), Byte(125)])
            })
            await Self.record("Xero.Files.Path.Associations.Count.get(objectIds:)", expected: 5) {
                do throws(Xero.Files.Failure) {
                    Benchmark.consume(try await Xero.Files.Path(api).associations.count.get(objectIds: []))
                } catch {}
            }
        }

        @Test
        func `A query of no object`() {
            Self.record("XeroFilesContracts.API.Associations.Count.Request.GetQuery.init(objectIds:)", expected: 0) {
                Benchmark.consume(XeroFilesContracts.API.Associations.Count.Request.GetQuery(objectIds: []))
            }
        }
    }
#endif
