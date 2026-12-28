import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Xero_Bank_Feeds_Types

extension XeroBankFeedsContracts.API.FeedConnections {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DeleteRequests: DeleteRequests.Interface, Sendable {
        public protocol Interface {
            func delete(
                _ headers: XeroBankFeedsContracts.API.FeedConnections.DeleteRequests.Request.DeleteHeaders,
                _ request: XeroBankFeedsContracts.API.FeedConnections.DeleteRequests.Request.Delete
            ) async throws(Xero.Bank.Feeds.Failure) -> Xero.Bank.Feeds.FeedConnections
        }
    }
}

extension XeroBankFeedsContracts.API.FeedConnections.DeleteRequests: HTTP.Interface {}

extension XeroBankFeedsContracts.API.FeedConnections.DeleteRequests.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "bankfeeds.xro/1.0/FeedConnections/DeleteRequests"
        HTTP.Header.record(XeroBankFeedsContracts.API.FeedConnections.DeleteRequests.Request.DeleteHeaders.self)
        HTTP.Body.json(XeroBankFeedsContracts.API.FeedConnections.DeleteRequests.Request.Delete.self)
    }
}

extension XeroBankFeedsContracts.API.FeedConnections.DeleteRequests {
    public enum Request {}
}

extension XeroBankFeedsContracts.API.FeedConnections.DeleteRequests.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroBankFeedsContracts.API.FeedConnections.DeleteRequests.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Bank.Feeds.Pagination?
        public var items: [Xero.Bank.Feeds.FeedConnection]?

        public init(pagination: Xero.Bank.Feeds.Pagination? = nil, items: [Xero.Bank.Feeds.FeedConnection]? = nil) {
            self.pagination = pagination
            self.items = items
        }
    }
}

extension XeroBankFeedsContracts.API.FeedConnections.DeleteRequests.Request.DeleteHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroBankFeedsContracts.API.FeedConnections.DeleteRequests.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
