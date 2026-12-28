public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import Xero_Identity_Types

extension XeroIdentityContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Connections: Connections.Interface, Sendable {
        public protocol Interface {
            func list(_ query: XeroIdentityContracts.API.Connections.Request.ListQuery) async throws(Xero.Identity.Failure) -> [Xero.Identity.Connection]
            func delete(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Identity.Failure)
        }
    }
}

extension XeroIdentityContracts.API.Connections: HTTP.Interface {}

extension XeroIdentityContracts.API.Connections.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "Connections"
        HTTP.Query.form(XeroIdentityContracts.API.Connections.Request.ListQuery.self)
    }
}

extension XeroIdentityContracts.API.Connections.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "Connections"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroIdentityContracts.API.Connections {
    public enum Request {}
}

extension XeroIdentityContracts.API.Connections.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("authEventId")
        public var authEventId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(authEventId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.authEventId = authEventId
        }
    }
}
