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
    public struct BankTransactions: BankTransactions.Interface, Sendable {
        public protocol Interface {
            var attachments: XeroAccountingContracts1.BankTransactions.Attachments { get }
            var history: XeroAccountingContracts1.BankTransactions.History { get }
            func list(
                _ query: XeroAccountingContracts1.BankTransactions.Request.ListQuery,
                _ headers: XeroAccountingContracts1.BankTransactions.Request.ListHeaders
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.BankTransactions
            func updateOrCreate(
                _ query: XeroAccountingContracts1.BankTransactions.Request.UpdateOrCreateQuery,
                _ headers: XeroAccountingContracts1.BankTransactions.Request.UpdateOrCreateHeaders,
                _ request: XeroAccountingContracts1.BankTransactions.Request.UpdateOrCreate
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.BankTransactions
            func create(
                _ query: XeroAccountingContracts1.BankTransactions.Request.CreateQuery,
                _ headers: XeroAccountingContracts1.BankTransactions.Request.CreateHeaders,
                _ request: XeroAccountingContracts1.BankTransactions.Request.Create
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.BankTransactions
            func get(
                bankTransactionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: XeroAccountingContracts1.BankTransactions.Request.GetQuery
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.BankTransactions
            func update(
                bankTransactionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: XeroAccountingContracts1.BankTransactions.Request.UpdateQuery,
                _ headers: XeroAccountingContracts1.BankTransactions.Request.UpdateHeaders,
                _ request: XeroAccountingContracts1.BankTransactions.Request.Update
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.BankTransactions
        }
    }
}

extension XeroAccountingContracts1.BankTransactions: HTTP.Interface {}

extension XeroAccountingContracts1.BankTransactions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/BankTransactions"
        HTTP.Query.form(XeroAccountingContracts1.BankTransactions.Request.ListQuery.self)
        HTTP.Header.record(XeroAccountingContracts1.BankTransactions.Request.ListHeaders.self)
    }
}

extension XeroAccountingContracts1.BankTransactions.UpdateOrCreate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api.xro/2.0/BankTransactions"
        HTTP.Query.form(XeroAccountingContracts1.BankTransactions.Request.UpdateOrCreateQuery.self)
        HTTP.Header.record(XeroAccountingContracts1.BankTransactions.Request.UpdateOrCreateHeaders.self)
        HTTP.Body.json(XeroAccountingContracts1.BankTransactions.Request.UpdateOrCreate.self)
    }
}

extension XeroAccountingContracts1.BankTransactions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api.xro/2.0/BankTransactions"
        HTTP.Query.form(XeroAccountingContracts1.BankTransactions.Request.CreateQuery.self)
        HTTP.Header.record(XeroAccountingContracts1.BankTransactions.Request.CreateHeaders.self)
        HTTP.Body.json(XeroAccountingContracts1.BankTransactions.Request.Create.self)
    }
}

extension XeroAccountingContracts1.BankTransactions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/BankTransactions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(XeroAccountingContracts1.BankTransactions.Request.GetQuery.self)
    }
}

extension XeroAccountingContracts1.BankTransactions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api.xro/2.0/BankTransactions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(XeroAccountingContracts1.BankTransactions.Request.UpdateQuery.self)
        HTTP.Header.record(XeroAccountingContracts1.BankTransactions.Request.UpdateHeaders.self)
        HTTP.Body.json(XeroAccountingContracts1.BankTransactions.Request.Update.self)
    }
}

extension XeroAccountingContracts1.BankTransactions {
    public enum Request {}
}

extension XeroAccountingContracts1.BankTransactions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var `where`: String?
        public var order: String?
        public var page: Int64?
        public var unitdp: Int64?
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("References")
        public var references: Xero.Accounting.Joined<String>?

        public init(where: String? = nil, order: String? = nil, page: Int64? = nil, unitdp: Int64? = nil, pageSize: Int64? = nil, references: Xero.Accounting.Joined<String>? = nil) {
            self.`where` = `where`
            self.order = order
            self.page = page
            self.unitdp = unitdp
            self.pageSize = pageSize
            self.references = references
        }
    }
}

extension XeroAccountingContracts1.BankTransactions.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.ifModifiedSince = ifModifiedSince
        }
    }
}

extension XeroAccountingContracts1.BankTransactions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateOrCreateQuery: Hashable, Sendable, Form.Coded {
        @Named("summarizeErrors")
        public var summarizeErrors: Bool?
        public var unitdp: Int64?

        public init(summarizeErrors: Bool? = nil, unitdp: Int64? = nil) {
            self.summarizeErrors = summarizeErrors
            self.unitdp = unitdp
        }
    }
}

extension XeroAccountingContracts1.BankTransactions.Request {
    public struct UpdateOrCreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts1.BankTransactions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateOrCreate: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Accounting.Pagination?
        @Named("Warnings")
        public var warnings: [Xero.Accounting.ValidationError]?
        @Named("BankTransactions")
        public var bankTransactions: [Xero.Accounting.BankTransaction]?

        public init(pagination: Xero.Accounting.Pagination? = nil, warnings: [Xero.Accounting.ValidationError]? = nil, bankTransactions: [Xero.Accounting.BankTransaction]? = nil) {
            self.pagination = pagination
            self.warnings = warnings
            self.bankTransactions = bankTransactions
        }
    }
}

extension XeroAccountingContracts1.BankTransactions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("summarizeErrors")
        public var summarizeErrors: Bool?
        public var unitdp: Int64?

        public init(summarizeErrors: Bool? = nil, unitdp: Int64? = nil) {
            self.summarizeErrors = summarizeErrors
            self.unitdp = unitdp
        }
    }
}

extension XeroAccountingContracts1.BankTransactions.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts1.BankTransactions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Accounting.Pagination?
        @Named("Warnings")
        public var warnings: [Xero.Accounting.ValidationError]?
        @Named("BankTransactions")
        public var bankTransactions: [Xero.Accounting.BankTransaction]?

        public init(pagination: Xero.Accounting.Pagination? = nil, warnings: [Xero.Accounting.ValidationError]? = nil, bankTransactions: [Xero.Accounting.BankTransaction]? = nil) {
            self.pagination = pagination
            self.warnings = warnings
            self.bankTransactions = bankTransactions
        }
    }
}

extension XeroAccountingContracts1.BankTransactions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var unitdp: Int64?

        public init(unitdp: Int64? = nil) {
            self.unitdp = unitdp
        }
    }
}

extension XeroAccountingContracts1.BankTransactions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var unitdp: Int64?

        public init(unitdp: Int64? = nil) {
            self.unitdp = unitdp
        }
    }
}

extension XeroAccountingContracts1.BankTransactions.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts1.BankTransactions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Accounting.Pagination?
        @Named("Warnings")
        public var warnings: [Xero.Accounting.ValidationError]?
        @Named("BankTransactions")
        public var bankTransactions: [Xero.Accounting.BankTransaction]?

        public init(pagination: Xero.Accounting.Pagination? = nil, warnings: [Xero.Accounting.ValidationError]? = nil, bankTransactions: [Xero.Accounting.BankTransaction]? = nil) {
            self.pagination = pagination
            self.warnings = warnings
            self.bankTransactions = bankTransactions
        }
    }
}

extension XeroAccountingContracts1.BankTransactions.Request.ListHeaders {
    public static var names: [String] { ["If-Modified-Since"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifModifiedSince: values.ifModifiedSince)
    }

    public var values: Values { .init(ifModifiedSince: ifModifiedSince) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts1.BankTransactions.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.ifModifiedSince = ifModifiedSince
        }
    }
}

extension XeroAccountingContracts1.BankTransactions.Request.UpdateOrCreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts1.BankTransactions.Request.UpdateOrCreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts1.BankTransactions.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts1.BankTransactions.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts1.BankTransactions.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts1.BankTransactions.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
