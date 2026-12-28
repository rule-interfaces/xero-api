public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Xero_Accounting_Types

extension XeroAccountingContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ExpenseClaims: ExpenseClaims.Interface, Sendable {
        public protocol Interface {
            var history: XeroAccountingContracts1.ExpenseClaims.History { get }
            func list(
                _ query: XeroAccountingContracts1.ExpenseClaims.Request.ListQuery,
                _ headers: XeroAccountingContracts1.ExpenseClaims.Request.ListHeaders
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.ExpenseClaims
            func create(
                _ headers: XeroAccountingContracts1.ExpenseClaims.Request.CreateHeaders,
                _ request: XeroAccountingContracts1.ExpenseClaims.Request.Create
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.ExpenseClaims
            func get(expenseClaimId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Accounting.Failure) -> Xero.Accounting.ExpenseClaims
            func update(
                expenseClaimId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroAccountingContracts1.ExpenseClaims.Request.UpdateHeaders,
                _ request: XeroAccountingContracts1.ExpenseClaims.Request.Update
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.ExpenseClaims
        }
    }
}

extension XeroAccountingContracts1.ExpenseClaims: HTTP.Interface {}

extension XeroAccountingContracts1.ExpenseClaims.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/ExpenseClaims"
        HTTP.Query.form(XeroAccountingContracts1.ExpenseClaims.Request.ListQuery.self)
        HTTP.Header.record(XeroAccountingContracts1.ExpenseClaims.Request.ListHeaders.self)
    }
}

extension XeroAccountingContracts1.ExpenseClaims.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api.xro/2.0/ExpenseClaims"
        HTTP.Header.record(XeroAccountingContracts1.ExpenseClaims.Request.CreateHeaders.self)
        HTTP.Body.json(XeroAccountingContracts1.ExpenseClaims.Request.Create.self)
    }
}

extension XeroAccountingContracts1.ExpenseClaims.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/ExpenseClaims"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroAccountingContracts1.ExpenseClaims.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api.xro/2.0/ExpenseClaims"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Header.record(XeroAccountingContracts1.ExpenseClaims.Request.UpdateHeaders.self)
        HTTP.Body.json(XeroAccountingContracts1.ExpenseClaims.Request.Update.self)
    }
}

extension XeroAccountingContracts1.ExpenseClaims {
    public enum Request {}
}

extension XeroAccountingContracts1.ExpenseClaims.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var `where`: String?
        public var order: String?

        public init(where: String? = nil, order: String? = nil) {
            self.`where` = `where`
            self.order = order
        }
    }
}

extension XeroAccountingContracts1.ExpenseClaims.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.ifModifiedSince = ifModifiedSince
        }
    }
}

extension XeroAccountingContracts1.ExpenseClaims.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts1.ExpenseClaims.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("ExpenseClaims")
        public var expenseClaims: [Xero.Accounting.ExpenseClaim]?

        public init(expenseClaims: [Xero.Accounting.ExpenseClaim]? = nil) {
            self.expenseClaims = expenseClaims
        }
    }
}

extension XeroAccountingContracts1.ExpenseClaims.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts1.ExpenseClaims.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("ExpenseClaims")
        public var expenseClaims: [Xero.Accounting.ExpenseClaim]?

        public init(expenseClaims: [Xero.Accounting.ExpenseClaim]? = nil) {
            self.expenseClaims = expenseClaims
        }
    }
}

extension XeroAccountingContracts1.ExpenseClaims.Request.ListHeaders {
    public static var names: [String] { ["If-Modified-Since"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifModifiedSince: values.ifModifiedSince)
    }

    public var values: Values { .init(ifModifiedSince: ifModifiedSince) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts1.ExpenseClaims.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.ifModifiedSince = ifModifiedSince
        }
    }
}

extension XeroAccountingContracts1.ExpenseClaims.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts1.ExpenseClaims.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts1.ExpenseClaims.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts1.ExpenseClaims.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
