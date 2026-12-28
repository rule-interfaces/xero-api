import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import Testing
import Xero_Identity
import Xero_Test_Support

@Suite struct `Xero.API.Laws Tests` {}

extension `Xero.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let call: Xero.Identity.API.Call = .connections(.list(.init()))
        let api = Xero.Identity.API(sending: { request in
            guard request.target.reference == "/Connections" else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(status: .ok, headers: [], content: "[]".utf8.map(Byte.init(bitPattern:)))
        })

        #expect(try Xero.Identity.API.router.request(for: call).target.reference == "/Connections")
        #expect(try Xero.Identity.API.Laws.reads(call))
        #expect(try await Xero.Identity.Path(api).connections.list().isEmpty)
    }
}
