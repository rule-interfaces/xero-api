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
    public struct Quotes: Quotes.Interface, Sendable {
        public protocol Interface {
            var history: XeroAccountingContracts2.Quotes.History { get }
            var pdf: XeroAccountingContracts2.Quotes.Pdf { get }
            var attachments: XeroAccountingContracts2.Quotes.Attachments { get }
            func list(
                _ query: XeroAccountingContracts2.Quotes.Request.ListQuery,
                _ headers: XeroAccountingContracts2.Quotes.Request.ListHeaders
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Quotes
            func updateOrCreate(
                _ query: XeroAccountingContracts2.Quotes.Request.UpdateOrCreateQuery,
                _ headers: XeroAccountingContracts2.Quotes.Request.UpdateOrCreateHeaders,
                _ request: XeroAccountingContracts2.Quotes.Request.UpdateOrCreate
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Quotes
            func create(
                _ query: XeroAccountingContracts2.Quotes.Request.CreateQuery,
                _ headers: XeroAccountingContracts2.Quotes.Request.CreateHeaders,
                _ request: XeroAccountingContracts2.Quotes.Request.Create
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Quotes
            func get(quoteId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Quotes
            func update(
                quoteId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroAccountingContracts2.Quotes.Request.UpdateHeaders,
                _ request: XeroAccountingContracts2.Quotes.Request.Update
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Quotes
        }
    }
}

extension XeroAccountingContracts2.Quotes: HTTP.Interface {}

extension XeroAccountingContracts2.Quotes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/Quotes"
        HTTP.Query.form(XeroAccountingContracts2.Quotes.Request.ListQuery.self)
        HTTP.Header.record(XeroAccountingContracts2.Quotes.Request.ListHeaders.self)
    }
}

extension XeroAccountingContracts2.Quotes.UpdateOrCreate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api.xro/2.0/Quotes"
        HTTP.Query.form(XeroAccountingContracts2.Quotes.Request.UpdateOrCreateQuery.self)
        HTTP.Header.record(XeroAccountingContracts2.Quotes.Request.UpdateOrCreateHeaders.self)
        HTTP.Body.json(XeroAccountingContracts2.Quotes.Request.UpdateOrCreate.self)
    }
}

extension XeroAccountingContracts2.Quotes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api.xro/2.0/Quotes"
        HTTP.Query.form(XeroAccountingContracts2.Quotes.Request.CreateQuery.self)
        HTTP.Header.record(XeroAccountingContracts2.Quotes.Request.CreateHeaders.self)
        HTTP.Body.json(XeroAccountingContracts2.Quotes.Request.Create.self)
    }
}

extension XeroAccountingContracts2.Quotes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/Quotes"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroAccountingContracts2.Quotes.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api.xro/2.0/Quotes"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Header.record(XeroAccountingContracts2.Quotes.Request.UpdateHeaders.self)
        HTTP.Body.json(XeroAccountingContracts2.Quotes.Request.Update.self)
    }
}

extension XeroAccountingContracts2.Quotes {
    public enum Request {}
}

extension XeroAccountingContracts2.Quotes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("DateFrom")
        public var dateFrom: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("DateTo")
        public var dateTo: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("ExpiryDateFrom")
        public var expiryDateFrom: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("ExpiryDateTo")
        public var expiryDateTo: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("ContactID")
        public var contactId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("Status")
        public var status: String?
        public var page: Int64?
        public var order: String?
        @Named("QuoteNumber")
        public var quoteNumber: String?

        public init(
            dateFrom: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            dateTo: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            expiryDateFrom: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            expiryDateTo: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            contactId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            status: String? = nil,
            page: Int64? = nil,
            order: String? = nil,
            quoteNumber: String? = nil
        ) {
            self.dateFrom = dateFrom
            self.dateTo = dateTo
            self.expiryDateFrom = expiryDateFrom
            self.expiryDateTo = expiryDateTo
            self.contactId = contactId
            self.status = status
            self.page = page
            self.order = order
            self.quoteNumber = quoteNumber
        }
    }
}

extension XeroAccountingContracts2.Quotes.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.ifModifiedSince = ifModifiedSince
        }
    }
}

extension XeroAccountingContracts2.Quotes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateOrCreateQuery: Hashable, Sendable, Form.Coded {
        @Named("summarizeErrors")
        public var summarizeErrors: Bool?

        public init(summarizeErrors: Bool? = nil) {
            self.summarizeErrors = summarizeErrors
        }
    }
}

extension XeroAccountingContracts2.Quotes.Request {
    public struct UpdateOrCreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts2.Quotes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateOrCreate: Hashable, Sendable, JSON.Coded {
        @Named("Quotes")
        public var quotes: [Xero.Accounting.Quote]?

        public init(quotes: [Xero.Accounting.Quote]? = nil) {
            self.quotes = quotes
        }
    }
}

extension XeroAccountingContracts2.Quotes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("summarizeErrors")
        public var summarizeErrors: Bool?

        public init(summarizeErrors: Bool? = nil) {
            self.summarizeErrors = summarizeErrors
        }
    }
}

extension XeroAccountingContracts2.Quotes.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts2.Quotes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("Quotes")
        public var quotes: [Xero.Accounting.Quote]?

        public init(quotes: [Xero.Accounting.Quote]? = nil) {
            self.quotes = quotes
        }
    }
}

extension XeroAccountingContracts2.Quotes.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts2.Quotes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("Quotes")
        public var quotes: [Xero.Accounting.Quote]?

        public init(quotes: [Xero.Accounting.Quote]? = nil) {
            self.quotes = quotes
        }
    }
}

extension XeroAccountingContracts2.Quotes.Request.ListHeaders {
    public static var names: [String] { ["If-Modified-Since"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifModifiedSince: values.ifModifiedSince)
    }

    public var values: Values { .init(ifModifiedSince: ifModifiedSince) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts2.Quotes.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.ifModifiedSince = ifModifiedSince
        }
    }
}

extension XeroAccountingContracts2.Quotes.Request.UpdateOrCreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts2.Quotes.Request.UpdateOrCreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts2.Quotes.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts2.Quotes.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts2.Quotes.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts2.Quotes.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
