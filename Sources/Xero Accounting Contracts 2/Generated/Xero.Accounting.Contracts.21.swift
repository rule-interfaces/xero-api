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

extension XeroAccountingContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PurchaseOrders: PurchaseOrders.Interface, Sendable {
        public protocol Interface {
            var pdf: XeroAccountingContracts2.PurchaseOrders.Pdf { get }
            var history: XeroAccountingContracts2.PurchaseOrders.History { get }
            var attachments: XeroAccountingContracts2.PurchaseOrders.Attachments { get }
            func list(
                _ query: XeroAccountingContracts2.PurchaseOrders.Request.ListQuery,
                _ headers: XeroAccountingContracts2.PurchaseOrders.Request.ListHeaders
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.PurchaseOrders
            func updateOrCreate(
                _ query: XeroAccountingContracts2.PurchaseOrders.Request.UpdateOrCreateQuery,
                _ headers: XeroAccountingContracts2.PurchaseOrders.Request.UpdateOrCreateHeaders,
                _ request: XeroAccountingContracts2.PurchaseOrders.Request.UpdateOrCreate
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.PurchaseOrders
            func create(
                _ query: XeroAccountingContracts2.PurchaseOrders.Request.CreateQuery,
                _ headers: XeroAccountingContracts2.PurchaseOrders.Request.CreateHeaders,
                _ request: XeroAccountingContracts2.PurchaseOrders.Request.Create
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.PurchaseOrders
            func get(purchaseOrderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Accounting.Failure) -> Xero.Accounting.PurchaseOrders
            func update(
                purchaseOrderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroAccountingContracts2.PurchaseOrders.Request.UpdateHeaders,
                _ request: XeroAccountingContracts2.PurchaseOrders.Request.Update
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.PurchaseOrders
            func get(purchaseOrderNumber: String) async throws(Xero.Accounting.Failure) -> Xero.Accounting.PurchaseOrders
        }
    }
}

extension XeroAccountingContracts2.PurchaseOrders: HTTP.Interface {}

extension XeroAccountingContracts2.PurchaseOrders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/PurchaseOrders"
        HTTP.Query.form(XeroAccountingContracts2.PurchaseOrders.Request.ListQuery.self)
        HTTP.Header.record(XeroAccountingContracts2.PurchaseOrders.Request.ListHeaders.self)
    }
}

extension XeroAccountingContracts2.PurchaseOrders.UpdateOrCreate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api.xro/2.0/PurchaseOrders"
        HTTP.Query.form(XeroAccountingContracts2.PurchaseOrders.Request.UpdateOrCreateQuery.self)
        HTTP.Header.record(XeroAccountingContracts2.PurchaseOrders.Request.UpdateOrCreateHeaders.self)
        HTTP.Body.json(XeroAccountingContracts2.PurchaseOrders.Request.UpdateOrCreate.self)
    }
}

extension XeroAccountingContracts2.PurchaseOrders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api.xro/2.0/PurchaseOrders"
        HTTP.Query.form(XeroAccountingContracts2.PurchaseOrders.Request.CreateQuery.self)
        HTTP.Header.record(XeroAccountingContracts2.PurchaseOrders.Request.CreateHeaders.self)
        HTTP.Body.json(XeroAccountingContracts2.PurchaseOrders.Request.Create.self)
    }
}

extension XeroAccountingContracts2.PurchaseOrders.GetPurchaseOrderId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/PurchaseOrders"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroAccountingContracts2.PurchaseOrders.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api.xro/2.0/PurchaseOrders"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Header.record(XeroAccountingContracts2.PurchaseOrders.Request.UpdateHeaders.self)
        HTTP.Body.json(XeroAccountingContracts2.PurchaseOrders.Request.Update.self)
    }
}

extension XeroAccountingContracts2.PurchaseOrders.GetPurchaseOrderNumber: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/PurchaseOrders"
        \.purchaseOrderNumber
    }
}

extension XeroAccountingContracts2.PurchaseOrders {
    public enum Request {}
}

extension XeroAccountingContracts2.PurchaseOrders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("Status")
        public var status: XeroAccountingContracts2.PurchaseOrders.Request.ListQuery.Status?
        @Named("DateFrom")
        public var dateFrom: String?
        @Named("DateTo")
        public var dateTo: String?
        public var order: String?
        public var page: Int64?
        @Named("pageSize")
        public var pageSize: Int64?

        public init(
            status: XeroAccountingContracts2.PurchaseOrders.Request.ListQuery.Status? = nil,
            dateFrom: String? = nil,
            dateTo: String? = nil,
            order: String? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil
        ) {
            self.status = status
            self.dateFrom = dateFrom
            self.dateTo = dateTo
            self.order = order
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension XeroAccountingContracts2.PurchaseOrders.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.ifModifiedSince = ifModifiedSince
        }
    }
}

extension XeroAccountingContracts2.PurchaseOrders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateOrCreateQuery: Hashable, Sendable, Form.Coded {
        @Named("summarizeErrors")
        public var summarizeErrors: Bool?

        public init(summarizeErrors: Bool? = nil) {
            self.summarizeErrors = summarizeErrors
        }
    }
}

extension XeroAccountingContracts2.PurchaseOrders.Request {
    public struct UpdateOrCreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts2.PurchaseOrders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateOrCreate: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Accounting.Pagination?
        @Named("Warnings")
        public var warnings: [Xero.Accounting.ValidationError]?
        @Named("PurchaseOrders")
        public var purchaseOrders: [Xero.Accounting.PurchaseOrder]?

        public init(pagination: Xero.Accounting.Pagination? = nil, warnings: [Xero.Accounting.ValidationError]? = nil, purchaseOrders: [Xero.Accounting.PurchaseOrder]? = nil) {
            self.pagination = pagination
            self.warnings = warnings
            self.purchaseOrders = purchaseOrders
        }
    }
}

extension XeroAccountingContracts2.PurchaseOrders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("summarizeErrors")
        public var summarizeErrors: Bool?

        public init(summarizeErrors: Bool? = nil) {
            self.summarizeErrors = summarizeErrors
        }
    }
}

extension XeroAccountingContracts2.PurchaseOrders.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts2.PurchaseOrders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Accounting.Pagination?
        @Named("Warnings")
        public var warnings: [Xero.Accounting.ValidationError]?
        @Named("PurchaseOrders")
        public var purchaseOrders: [Xero.Accounting.PurchaseOrder]?

        public init(pagination: Xero.Accounting.Pagination? = nil, warnings: [Xero.Accounting.ValidationError]? = nil, purchaseOrders: [Xero.Accounting.PurchaseOrder]? = nil) {
            self.pagination = pagination
            self.warnings = warnings
            self.purchaseOrders = purchaseOrders
        }
    }
}

extension XeroAccountingContracts2.PurchaseOrders.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts2.PurchaseOrders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Accounting.Pagination?
        @Named("Warnings")
        public var warnings: [Xero.Accounting.ValidationError]?
        @Named("PurchaseOrders")
        public var purchaseOrders: [Xero.Accounting.PurchaseOrder]?

        public init(pagination: Xero.Accounting.Pagination? = nil, warnings: [Xero.Accounting.ValidationError]? = nil, purchaseOrders: [Xero.Accounting.PurchaseOrder]? = nil) {
            self.pagination = pagination
            self.warnings = warnings
            self.purchaseOrders = purchaseOrders
        }
    }
}

extension XeroAccountingContracts2.PurchaseOrders.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension XeroAccountingContracts2.PurchaseOrders.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case draft = "DRAFT"
        case submitted = "SUBMITTED"
        case authorised = "AUTHORISED"
        case billed = "BILLED"
        case deleted = "DELETED"
    }
}

extension XeroAccountingContracts2.PurchaseOrders.Request.ListHeaders {
    public static var names: [String] { ["If-Modified-Since"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifModifiedSince: values.ifModifiedSince)
    }

    public var values: Values { .init(ifModifiedSince: ifModifiedSince) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts2.PurchaseOrders.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.ifModifiedSince = ifModifiedSince
        }
    }
}

extension XeroAccountingContracts2.PurchaseOrders.Request.UpdateOrCreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts2.PurchaseOrders.Request.UpdateOrCreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts2.PurchaseOrders.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts2.PurchaseOrders.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts2.PurchaseOrders.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts2.PurchaseOrders.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
