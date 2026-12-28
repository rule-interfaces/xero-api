#if HTTPClient
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_3986
    import IETF_RFC_6750
    import IETF_RFC_9110
    import Synchronization
    import Testing
    import Xero_Accounting
    import Xero_Files
    import Xero_HTTP_Client
    import Xero_Identity

    @Suite struct `Xero HTTP Client Tests` {}

    extension `Xero HTTP Client Tests` {
        private static func sent(_ call: (HTTP.Client) async throws -> Void) async throws -> HTTP.Router.Request {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .forbidden)
            }
            try await call(network)
            return try #require(asked.withLock { $0.first })
        }

        private static func text(_ request: HTTP.Router.Request) -> Swift.String {
            Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
        }

        @Test
        func `the client sends a whole request with the token and the tenant`() async throws {
            let request = try await Self.sent { network in
                let client = try Xero.client(at: Xero.origin(), token: IETF.RFC.`6750`.Bearer(token: "token"), tenant: "tenant", over: network)
                let accounting = Xero.Accounting.Path(Xero.Accounting.API(over: client))
                await #expect(throws: Xero.Failure.self) {
                    _ = try await accounting.currencies.create(.init(), .init(description: "Australian Dollar"))
                }
            }

            #expect(request.method == .put)
            #expect(request.target.reference == "https://api.xero.com/api.xro/2.0/Currencies")
            #expect(request.headers[.authorization].map(\.text) == ["Bearer token"])
            #expect(request.headers[Xero.Tenant.field].map(\.text) == ["tenant"])
            #expect(request.headers[.contentType].map(\.text) == ["application/json"])
            #expect(Self.text(request) == #"{"Description":"Australian Dollar"}"#)
        }

        @Test
        func `the client of the connections sends no tenant`() async throws {
            let request = try await Self.sent { network in
                let client = try Xero.client(at: Xero.origin(), token: IETF.RFC.`6750`.Bearer(token: "token"), over: network)
                let identity = Xero.Identity.Path(Xero.Identity.API(over: client))
                await #expect(throws: Xero.Failure.self) {
                    _ = try await identity.connections.list()
                }
            }

            #expect(request.target.reference == "https://api.xero.com/Connections")
            #expect(request.headers[Xero.Tenant.field].isEmpty)
        }

        @Test
        func `a call of Files goes to the path of Files`() async throws {
            let request = try await Self.sent { network in
                let client = try Xero.client(at: Xero.origin(), token: IETF.RFC.`6750`.Bearer(token: "token"), tenant: "tenant", over: network)
                let files = Xero.Files.Path(Xero.Files.API(over: client))
                await #expect(throws: Xero.Failure.self) {
                    _ = try await files.inbox.get()
                }
            }

            #expect(request.target.reference == "https://api.xero.com/files.xro/1.0/Inbox")
        }
    }
#endif
