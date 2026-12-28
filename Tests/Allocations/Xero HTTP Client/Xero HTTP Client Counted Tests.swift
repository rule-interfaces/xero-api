#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_6750
    import IETF_RFC_9110
    import Testing
    import Xero
    import Xero_HTTP_Client

    extension Allocations {
        @Test
        func `Origin of Xero`() {
            Self.record("Xero.origin()", expected: 0) {
                do throws(IETF.RFC.`3986`.Error) {
                    Benchmark.consume(try Xero.origin())
                } catch {}
            }
        }

        @Test
        func `Clients with a token`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
            let origin = IETF.RFC.`3986`.URI(unchecked: "https://api.xero.com")
            let tenant: Xero.Tenant = "tenant"
            do throws(IETF.RFC.`6750`.Bearer.Error) {
                let token = try IETF.RFC.`6750`.Bearer(token: "token")
                Self.record("Xero.client(at:token:over:)", expected: 11) {
                    do throws(IETF.RFC.`9110`.Field.Error) {
                        Benchmark.consume(try Xero.client(at: origin, token: token, over: network))
                    } catch {}
                }
                Self.record("Xero.client(at:token:tenant:over:)", expected: 15) {
                    do throws(IETF.RFC.`9110`.Field.Error) {
                        Benchmark.consume(try Xero.client(at: origin, token: token, tenant: tenant, over: network))
                    } catch {}
                }
            } catch {
                Issue.record(error)
            }
        }
    }
#endif
