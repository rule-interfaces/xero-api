public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_IETF_RFC_4122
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
    public struct Invoices: Invoices.Interface, Sendable {
        public protocol Interface {
            var pdf: XeroAccountingContracts1.Invoices.Pdf { get }
            var attachments: XeroAccountingContracts1.Invoices.Attachments { get }
            var onlineInvoice: XeroAccountingContracts1.Invoices.OnlineInvoice { get }
            var history: XeroAccountingContracts1.Invoices.History { get }
            func list(
                _ query: XeroAccountingContracts1.Invoices.Request.ListQuery,
                _ headers: XeroAccountingContracts1.Invoices.Request.ListHeaders
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Invoices
            func updateOrCreate(
                _ query: XeroAccountingContracts1.Invoices.Request.UpdateOrCreateQuery,
                _ headers: XeroAccountingContracts1.Invoices.Request.UpdateOrCreateHeaders,
                _ request: XeroAccountingContracts1.Invoices.Request.UpdateOrCreate
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Invoices
            func create(
                _ query: XeroAccountingContracts1.Invoices.Request.CreateQuery,
                _ headers: XeroAccountingContracts1.Invoices.Request.CreateHeaders,
                _ request: XeroAccountingContracts1.Invoices.Request.Create
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Invoices
            func get(invoiceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ query: XeroAccountingContracts1.Invoices.Request.GetQuery) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Invoices
            func update(
                invoiceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: XeroAccountingContracts1.Invoices.Request.UpdateQuery,
                _ headers: XeroAccountingContracts1.Invoices.Request.UpdateHeaders,
                _ request: XeroAccountingContracts1.Invoices.Request.Update
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Invoices
            func email(
                invoiceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroAccountingContracts1.Invoices.Request.EmailHeaders,
                _ request: XeroAccountingContracts1.Invoices.Request.Email
            ) async throws(Xero.Accounting.Failure)
        }
    }
}

extension XeroAccountingContracts1.Invoices: HTTP.Interface {}

extension XeroAccountingContracts1.Invoices.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/Invoices"
        HTTP.Query.form(XeroAccountingContracts1.Invoices.Request.ListQuery.self)
        HTTP.Header.record(XeroAccountingContracts1.Invoices.Request.ListHeaders.self)
    }
}

extension XeroAccountingContracts1.Invoices.UpdateOrCreate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api.xro/2.0/Invoices"
        HTTP.Query.form(XeroAccountingContracts1.Invoices.Request.UpdateOrCreateQuery.self)
        HTTP.Header.record(XeroAccountingContracts1.Invoices.Request.UpdateOrCreateHeaders.self)
        HTTP.Body.json(XeroAccountingContracts1.Invoices.Request.UpdateOrCreate.self)
    }
}

extension XeroAccountingContracts1.Invoices.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api.xro/2.0/Invoices"
        HTTP.Query.form(XeroAccountingContracts1.Invoices.Request.CreateQuery.self)
        HTTP.Header.record(XeroAccountingContracts1.Invoices.Request.CreateHeaders.self)
        HTTP.Body.json(XeroAccountingContracts1.Invoices.Request.Create.self)
    }
}

extension XeroAccountingContracts1.Invoices.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/Invoices"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(XeroAccountingContracts1.Invoices.Request.GetQuery.self)
    }
}

extension XeroAccountingContracts1.Invoices.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api.xro/2.0/Invoices"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(XeroAccountingContracts1.Invoices.Request.UpdateQuery.self)
        HTTP.Header.record(XeroAccountingContracts1.Invoices.Request.UpdateHeaders.self)
        HTTP.Body.json(XeroAccountingContracts1.Invoices.Request.Update.self)
    }
}

extension XeroAccountingContracts1.Invoices.Email: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api.xro/2.0/Invoices"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "Email"
        HTTP.Header.record(XeroAccountingContracts1.Invoices.Request.EmailHeaders.self)
        HTTP.Body.json(XeroAccountingContracts1.Invoices.Request.Email.self)
    }
}

extension XeroAccountingContracts1.Invoices {
    public enum Request {}
}

extension XeroAccountingContracts1.Invoices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var `where`: String?
        public var order: String?
        @Named("IDs")
        public var ids: Xero.Accounting.Joined<Coder::Coder.Text<IETF.RFC.`9562`.UUID>>?
        @Named("InvoiceNumbers")
        public var invoiceNumbers: Xero.Accounting.Joined<String>?
        @Named("ContactIDs")
        public var contactIds: Xero.Accounting.Joined<Coder::Coder.Text<IETF.RFC.`9562`.UUID>>?
        @Named("Statuses")
        public var statuses: Xero.Accounting.Joined<String>?
        public var page: Int64?
        @Named("includeArchived")
        public var includeArchived: Bool?
        @Named("createdByMyApp")
        public var createdByMyApp: Bool?
        public var unitdp: Int64?
        @Named("summaryOnly")
        public var summaryOnly: Bool?
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("searchTerm")
        public var searchTerm: String?

        public init(
            where: String? = nil,
            order: String? = nil,
            ids: Xero.Accounting.Joined<Coder::Coder.Text<IETF.RFC.`9562`.UUID>>? = nil,
            invoiceNumbers: Xero.Accounting.Joined<String>? = nil,
            contactIds: Xero.Accounting.Joined<Coder::Coder.Text<IETF.RFC.`9562`.UUID>>? = nil,
            statuses: Xero.Accounting.Joined<String>? = nil,
            page: Int64? = nil,
            includeArchived: Bool? = nil,
            createdByMyApp: Bool? = nil,
            unitdp: Int64? = nil,
            summaryOnly: Bool? = nil,
            pageSize: Int64? = nil,
            searchTerm: String? = nil
        ) {
            self.`where` = `where`
            self.order = order
            self.ids = ids
            self.invoiceNumbers = invoiceNumbers
            self.contactIds = contactIds
            self.statuses = statuses
            self.page = page
            self.includeArchived = includeArchived
            self.createdByMyApp = createdByMyApp
            self.unitdp = unitdp
            self.summaryOnly = summaryOnly
            self.pageSize = pageSize
            self.searchTerm = searchTerm
        }
    }
}

extension XeroAccountingContracts1.Invoices.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.ifModifiedSince = ifModifiedSince
        }
    }
}

extension XeroAccountingContracts1.Invoices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateOrCreateQuery: Hashable, Sendable, Form.Coded {
        @Named("summarizeErrors")
        public var summarizeErrors: Bool?
        public var unitdp: Int64?
        @Named("allowBackorders")
        public var allowBackorders: Bool?

        public init(summarizeErrors: Bool? = nil, unitdp: Int64? = nil, allowBackorders: Bool? = nil) {
            self.summarizeErrors = summarizeErrors
            self.unitdp = unitdp
            self.allowBackorders = allowBackorders
        }
    }
}

extension XeroAccountingContracts1.Invoices.Request {
    public struct UpdateOrCreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts1.Invoices.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateOrCreate: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Accounting.Pagination?
        @Named("Warnings")
        public var warnings: [Xero.Accounting.ValidationError]?
        @Named("Invoices")
        public var invoices: [Xero.Accounting.Invoice]?

        public init(pagination: Xero.Accounting.Pagination? = nil, warnings: [Xero.Accounting.ValidationError]? = nil, invoices: [Xero.Accounting.Invoice]? = nil) {
            self.pagination = pagination
            self.warnings = warnings
            self.invoices = invoices
        }
    }
}

extension XeroAccountingContracts1.Invoices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("summarizeErrors")
        public var summarizeErrors: Bool?
        public var unitdp: Int64?
        @Named("allowBackorders")
        public var allowBackorders: Bool?

        public init(summarizeErrors: Bool? = nil, unitdp: Int64? = nil, allowBackorders: Bool? = nil) {
            self.summarizeErrors = summarizeErrors
            self.unitdp = unitdp
            self.allowBackorders = allowBackorders
        }
    }
}

extension XeroAccountingContracts1.Invoices.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts1.Invoices.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Accounting.Pagination?
        @Named("Warnings")
        public var warnings: [Xero.Accounting.ValidationError]?
        @Named("Invoices")
        public var invoices: [Xero.Accounting.Invoice]?

        public init(pagination: Xero.Accounting.Pagination? = nil, warnings: [Xero.Accounting.ValidationError]? = nil, invoices: [Xero.Accounting.Invoice]? = nil) {
            self.pagination = pagination
            self.warnings = warnings
            self.invoices = invoices
        }
    }
}

extension XeroAccountingContracts1.Invoices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var unitdp: Int64?

        public init(unitdp: Int64? = nil) {
            self.unitdp = unitdp
        }
    }
}

extension XeroAccountingContracts1.Invoices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var unitdp: Int64?
        @Named("allowBackorders")
        public var allowBackorders: Bool?

        public init(unitdp: Int64? = nil, allowBackorders: Bool? = nil) {
            self.unitdp = unitdp
            self.allowBackorders = allowBackorders
        }
    }
}

extension XeroAccountingContracts1.Invoices.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts1.Invoices.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Accounting.Pagination?
        @Named("Warnings")
        public var warnings: [Xero.Accounting.ValidationError]?
        @Named("Invoices")
        public var invoices: [Xero.Accounting.Invoice]?

        public init(pagination: Xero.Accounting.Pagination? = nil, warnings: [Xero.Accounting.ValidationError]? = nil, invoices: [Xero.Accounting.Invoice]? = nil) {
            self.pagination = pagination
            self.warnings = warnings
            self.invoices = invoices
        }
    }
}

extension XeroAccountingContracts1.Invoices.Request {
    public struct EmailHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts1.Invoices.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Email: Hashable, Sendable, JSON.Coded {
        @Named("Status")
        public var status: String?

        public init(status: String? = nil) {
            self.status = status
        }
    }
}

extension XeroAccountingContracts1.Invoices.Request.ListHeaders {
    public static var names: [String] { ["If-Modified-Since"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifModifiedSince: values.ifModifiedSince)
    }

    public var values: Values { .init(ifModifiedSince: ifModifiedSince) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts1.Invoices.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.ifModifiedSince = ifModifiedSince
        }
    }
}

extension XeroAccountingContracts1.Invoices.Request.UpdateOrCreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts1.Invoices.Request.UpdateOrCreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts1.Invoices.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts1.Invoices.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts1.Invoices.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts1.Invoices.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts1.Invoices.Request.EmailHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts1.Invoices.Request.EmailHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
