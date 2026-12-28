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
    public struct BatchPayments: BatchPayments.Interface, Sendable {
        public protocol Interface {
            var history: XeroAccountingContracts1.BatchPayments.History { get }
            func list(
                _ query: XeroAccountingContracts1.BatchPayments.Request.ListQuery,
                _ headers: XeroAccountingContracts1.BatchPayments.Request.ListHeaders
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.BatchPayments
            func delete(
                _ headers: XeroAccountingContracts1.BatchPayments.Request.DeleteHeaders2,
                _ request: XeroAccountingContracts1.BatchPayments.Request.DeleteHeaders
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.BatchPayments
            func create(
                _ query: XeroAccountingContracts1.BatchPayments.Request.CreateQuery,
                _ headers: XeroAccountingContracts1.BatchPayments.Request.CreateHeaders,
                _ request: XeroAccountingContracts1.BatchPayments.Request.Create
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.BatchPayments
            func get(batchPaymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Accounting.Failure) -> Xero.Accounting.BatchPayments
            func delete(
                batchPaymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroAccountingContracts1.BatchPayments.Request.DeleteBatchPaymentIdHeaders,
                _ request: XeroAccountingContracts1.BatchPayments.Request.DeleteBatchPaymentId
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.BatchPayments
        }
    }
}

extension XeroAccountingContracts1.BatchPayments: HTTP.Interface {}

extension XeroAccountingContracts1.BatchPayments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/BatchPayments"
        HTTP.Query.form(XeroAccountingContracts1.BatchPayments.Request.ListQuery.self)
        HTTP.Header.record(XeroAccountingContracts1.BatchPayments.Request.ListHeaders.self)
    }
}

extension XeroAccountingContracts1.BatchPayments.DeleteHeaders: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api.xro/2.0/BatchPayments"
        HTTP.Header.record(XeroAccountingContracts1.BatchPayments.Request.DeleteHeaders2.self)
        HTTP.Body.json(XeroAccountingContracts1.BatchPayments.Request.DeleteHeaders.self)
    }
}

extension XeroAccountingContracts1.BatchPayments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api.xro/2.0/BatchPayments"
        HTTP.Query.form(XeroAccountingContracts1.BatchPayments.Request.CreateQuery.self)
        HTTP.Header.record(XeroAccountingContracts1.BatchPayments.Request.CreateHeaders.self)
        HTTP.Body.json(XeroAccountingContracts1.BatchPayments.Request.Create.self)
    }
}

extension XeroAccountingContracts1.BatchPayments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/BatchPayments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroAccountingContracts1.BatchPayments.DeleteBatchPaymentId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api.xro/2.0/BatchPayments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Header.record(XeroAccountingContracts1.BatchPayments.Request.DeleteBatchPaymentIdHeaders.self)
        HTTP.Body.json(XeroAccountingContracts1.BatchPayments.Request.DeleteBatchPaymentId.self)
    }
}

extension XeroAccountingContracts1.BatchPayments {
    public enum Request {}
}

extension XeroAccountingContracts1.BatchPayments.Request {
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

extension XeroAccountingContracts1.BatchPayments.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.ifModifiedSince = ifModifiedSince
        }
    }
}

extension XeroAccountingContracts1.BatchPayments.Request {
    public struct DeleteHeaders2: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts1.BatchPayments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteHeaders: Hashable, Sendable, JSON.Coded {
        @Named("BatchPaymentID")
        public var batchPaymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("Status")
        public var status: String

        public init(batchPaymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, status: String) {
            self.batchPaymentId = batchPaymentId
            self.status = status
        }
    }
}

extension XeroAccountingContracts1.BatchPayments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("summarizeErrors")
        public var summarizeErrors: Bool?

        public init(summarizeErrors: Bool? = nil) {
            self.summarizeErrors = summarizeErrors
        }
    }
}

extension XeroAccountingContracts1.BatchPayments.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts1.BatchPayments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("BatchPayments")
        public var batchPayments: [Xero.Accounting.BatchPayment]?

        public init(batchPayments: [Xero.Accounting.BatchPayment]? = nil) {
            self.batchPayments = batchPayments
        }
    }
}

extension XeroAccountingContracts1.BatchPayments.Request {
    public struct DeleteBatchPaymentIdHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts1.BatchPayments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteBatchPaymentId: Hashable, Sendable, JSON.Coded {
        @Named("Status")
        public var status: String

        public init(status: String) {
            self.status = status
        }
    }
}

extension XeroAccountingContracts1.BatchPayments.Request.ListHeaders {
    public static var names: [String] { ["If-Modified-Since"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifModifiedSince: values.ifModifiedSince)
    }

    public var values: Values { .init(ifModifiedSince: ifModifiedSince) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts1.BatchPayments.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.ifModifiedSince = ifModifiedSince
        }
    }
}

extension XeroAccountingContracts1.BatchPayments.Request.DeleteHeaders2 {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts1.BatchPayments.Request.DeleteHeaders2 {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts1.BatchPayments.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts1.BatchPayments.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts1.BatchPayments.Request.DeleteBatchPaymentIdHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts1.BatchPayments.Request.DeleteBatchPaymentIdHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
