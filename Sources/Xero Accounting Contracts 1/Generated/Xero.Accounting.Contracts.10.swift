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
    public struct BankTransfers: BankTransfers.Interface, Sendable {
        public protocol Interface {
            var attachments: XeroAccountingContracts1.BankTransfers.Attachments { get }
            var history: XeroAccountingContracts1.BankTransfers.History { get }
            func list(
                _ query: XeroAccountingContracts1.BankTransfers.Request.ListQuery,
                _ headers: XeroAccountingContracts1.BankTransfers.Request.ListHeaders
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.BankTransfers
            func delete(
                _ query: XeroAccountingContracts1.BankTransfers.Request.DeleteQuery2,
                _ headers: XeroAccountingContracts1.BankTransfers.Request.DeleteQueryHeaders,
                _ request: XeroAccountingContracts1.BankTransfers.Request.DeleteQuery
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.BankTransfers
            func create(
                _ headers: XeroAccountingContracts1.BankTransfers.Request.CreateHeaders,
                _ request: XeroAccountingContracts1.BankTransfers.Request.Create
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.BankTransfers
            func get(bankTransferId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Accounting.Failure) -> Xero.Accounting.BankTransfers
            func delete(
                bankTransferId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroAccountingContracts1.BankTransfers.Request.DeleteBankTransferIdHeaders,
                _ request: XeroAccountingContracts1.BankTransfers.Request.DeleteBankTransferId
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.BankTransfers
        }
    }
}

extension XeroAccountingContracts1.BankTransfers: HTTP.Interface {}

extension XeroAccountingContracts1.BankTransfers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/BankTransfers"
        HTTP.Query.form(XeroAccountingContracts1.BankTransfers.Request.ListQuery.self)
        HTTP.Header.record(XeroAccountingContracts1.BankTransfers.Request.ListHeaders.self)
    }
}

extension XeroAccountingContracts1.BankTransfers.DeleteQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api.xro/2.0/BankTransfers"
        HTTP.Query.form(XeroAccountingContracts1.BankTransfers.Request.DeleteQuery2.self)
        HTTP.Header.record(XeroAccountingContracts1.BankTransfers.Request.DeleteQueryHeaders.self)
        HTTP.Body.json(XeroAccountingContracts1.BankTransfers.Request.DeleteQuery.self)
    }
}

extension XeroAccountingContracts1.BankTransfers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api.xro/2.0/BankTransfers"
        HTTP.Header.record(XeroAccountingContracts1.BankTransfers.Request.CreateHeaders.self)
        HTTP.Body.json(XeroAccountingContracts1.BankTransfers.Request.Create.self)
    }
}

extension XeroAccountingContracts1.BankTransfers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/BankTransfers"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroAccountingContracts1.BankTransfers.DeleteBankTransferId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api.xro/2.0/BankTransfers"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Header.record(XeroAccountingContracts1.BankTransfers.Request.DeleteBankTransferIdHeaders.self)
        HTTP.Body.json(XeroAccountingContracts1.BankTransfers.Request.DeleteBankTransferId.self)
    }
}

extension XeroAccountingContracts1.BankTransfers {
    public enum Request {}
}

extension XeroAccountingContracts1.BankTransfers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var `where`: String?
        public var order: String?
        @Named("includeDeleted")
        public var includeDeleted: Bool?

        public init(where: String? = nil, order: String? = nil, includeDeleted: Bool? = nil) {
            self.`where` = `where`
            self.order = order
            self.includeDeleted = includeDeleted
        }
    }
}

extension XeroAccountingContracts1.BankTransfers.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.ifModifiedSince = ifModifiedSince
        }
    }
}

extension XeroAccountingContracts1.BankTransfers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery2: Hashable, Sendable, Form.Coded {
        @Named("summarizeErrors")
        public var summarizeErrors: Bool?

        public init(summarizeErrors: Bool? = nil) {
            self.summarizeErrors = summarizeErrors
        }
    }
}

extension XeroAccountingContracts1.BankTransfers.Request {
    public struct DeleteQueryHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts1.BankTransfers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteQuery: Hashable, Sendable, JSON.Coded {
        @Named("BankTransfers")
        public var bankTransfers: [Xero.Accounting.BankTransferDelete]?

        public init(bankTransfers: [Xero.Accounting.BankTransferDelete]? = nil) {
            self.bankTransfers = bankTransfers
        }
    }
}

extension XeroAccountingContracts1.BankTransfers.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts1.BankTransfers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("BankTransfers")
        public var bankTransfers: [Xero.Accounting.BankTransfer]?

        public init(bankTransfers: [Xero.Accounting.BankTransfer]? = nil) {
            self.bankTransfers = bankTransfers
        }
    }
}

extension XeroAccountingContracts1.BankTransfers.Request {
    public struct DeleteBankTransferIdHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts1.BankTransfers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteBankTransferId: Hashable, Sendable, JSON.Coded {
        @Named("Status")
        public var status: String

        public init(status: String) {
            self.status = status
        }
    }
}

extension XeroAccountingContracts1.BankTransfers.Request.ListHeaders {
    public static var names: [String] { ["If-Modified-Since"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifModifiedSince: values.ifModifiedSince)
    }

    public var values: Values { .init(ifModifiedSince: ifModifiedSince) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts1.BankTransfers.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.ifModifiedSince = ifModifiedSince
        }
    }
}

extension XeroAccountingContracts1.BankTransfers.Request.DeleteQueryHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts1.BankTransfers.Request.DeleteQueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts1.BankTransfers.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts1.BankTransfers.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts1.BankTransfers.Request.DeleteBankTransferIdHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts1.BankTransfers.Request.DeleteBankTransferIdHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
