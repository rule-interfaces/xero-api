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
    public struct Statements: Statements.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: XeroBankFeedsContracts.API.Statements.Request.ListQuery,
                _ headers: XeroBankFeedsContracts.API.Statements.Request.ListHeaders
            ) async throws(Xero.Bank.Feeds.Failure) -> Xero.Bank.Feeds.Statements
            func create(
                _ headers: XeroBankFeedsContracts.API.Statements.Request.CreateHeaders,
                _ request: XeroBankFeedsContracts.API.Statements.Request.Create
            ) async throws(Xero.Bank.Feeds.Failure) -> Xero.Bank.Feeds.Statements
            func get(statementId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Bank.Feeds.Failure) -> Xero.Bank.Feeds.Statement
        }
    }
}

extension XeroBankFeedsContracts.API.Statements: HTTP.Interface {}

extension XeroBankFeedsContracts.API.Statements.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bankfeeds.xro/1.0/Statements"
        HTTP.Query.form(XeroBankFeedsContracts.API.Statements.Request.ListQuery.self)
        HTTP.Header.record(XeroBankFeedsContracts.API.Statements.Request.ListHeaders.self)
    }
}

extension XeroBankFeedsContracts.API.Statements.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "bankfeeds.xro/1.0/Statements"
        HTTP.Header.record(XeroBankFeedsContracts.API.Statements.Request.CreateHeaders.self)
        HTTP.Body.json(XeroBankFeedsContracts.API.Statements.Request.Create.self)
    }
}

extension XeroBankFeedsContracts.API.Statements.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bankfeeds.xro/1.0/Statements"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroBankFeedsContracts.API.Statements {
    public enum Request {}
}

extension XeroBankFeedsContracts.API.Statements.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int32?
        @Named("pageSize")
        public var pageSize: Int32?

        public init(page: Int32? = nil, pageSize: Int32? = nil) {
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension XeroBankFeedsContracts.API.Statements.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xeroApplicationId: String?
        public var xeroUserId: String?

        public init(xeroApplicationId: String? = nil, xeroUserId: String? = nil) {
            self.xeroApplicationId = xeroApplicationId
            self.xeroUserId = xeroUserId
        }
    }
}

extension XeroBankFeedsContracts.API.Statements.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroBankFeedsContracts.API.Statements.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Bank.Feeds.Pagination?
        public var items: [Xero.Bank.Feeds.Statement]?

        public init(pagination: Xero.Bank.Feeds.Pagination? = nil, items: [Xero.Bank.Feeds.Statement]? = nil) {
            self.pagination = pagination
            self.items = items
        }
    }
}

extension XeroBankFeedsContracts.API.Statements.Request.ListHeaders {
    public static var names: [String] { ["Xero-Application-Id", "Xero-User-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xeroApplicationId: values.xeroApplicationId, xeroUserId: values.xeroUserId)
    }

    public var values: Values { .init(xeroApplicationId: xeroApplicationId, xeroUserId: xeroUserId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroBankFeedsContracts.API.Statements.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Xero-Application-Id")
        public var xeroApplicationId: String?
        @Named("Xero-User-Id")
        public var xeroUserId: String?

        public init(xeroApplicationId: String? = nil, xeroUserId: String? = nil) {
            self.xeroApplicationId = xeroApplicationId
            self.xeroUserId = xeroUserId
        }
    }
}

extension XeroBankFeedsContracts.API.Statements.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroBankFeedsContracts.API.Statements.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
