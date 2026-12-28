public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Xero_Bank_Feeds_Types

extension XeroBankFeedsContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FeedConnections: FeedConnections.Interface, Sendable {
        public protocol Interface {
            var deleteRequests: XeroBankFeedsContracts.API.FeedConnections.DeleteRequests { get }
            func list(_ query: XeroBankFeedsContracts.API.FeedConnections.Request.ListQuery) async throws(Xero.Bank.Feeds.Failure) -> Xero.Bank.Feeds.FeedConnections
            func create(
                _ headers: XeroBankFeedsContracts.API.FeedConnections.Request.CreateHeaders,
                _ request: XeroBankFeedsContracts.API.FeedConnections.Request.Create
            ) async throws(Xero.Bank.Feeds.Failure) -> Xero.Bank.Feeds.FeedConnections
            func get(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Bank.Feeds.Failure) -> Xero.Bank.Feeds.FeedConnection
        }
    }
}

extension XeroBankFeedsContracts.API.FeedConnections: HTTP.Interface {}

extension XeroBankFeedsContracts.API.FeedConnections.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bankfeeds.xro/1.0/FeedConnections"
        HTTP.Query.form(XeroBankFeedsContracts.API.FeedConnections.Request.ListQuery.self)
    }
}

extension XeroBankFeedsContracts.API.FeedConnections.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "bankfeeds.xro/1.0/FeedConnections"
        HTTP.Header.record(XeroBankFeedsContracts.API.FeedConnections.Request.CreateHeaders.self)
        HTTP.Body.json(XeroBankFeedsContracts.API.FeedConnections.Request.Create.self)
    }
}

extension XeroBankFeedsContracts.API.FeedConnections.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bankfeeds.xro/1.0/FeedConnections"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroBankFeedsContracts.API.FeedConnections {
    public enum Request {}
}

extension XeroBankFeedsContracts.API.FeedConnections.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        @Named("pageSize")
        public var pageSize: Int64?

        public init(page: Int64? = nil, pageSize: Int64? = nil) {
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension XeroBankFeedsContracts.API.FeedConnections.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroBankFeedsContracts.API.FeedConnections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Bank.Feeds.Pagination?
        public var items: [Xero.Bank.Feeds.FeedConnection]?

        public init(pagination: Xero.Bank.Feeds.Pagination? = nil, items: [Xero.Bank.Feeds.FeedConnection]? = nil) {
            self.pagination = pagination
            self.items = items
        }
    }
}

extension XeroBankFeedsContracts.API.FeedConnections.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroBankFeedsContracts.API.FeedConnections.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
