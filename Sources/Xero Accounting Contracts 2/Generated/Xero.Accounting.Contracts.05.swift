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
    public struct ManualJournals: ManualJournals.Interface, Sendable {
        public protocol Interface {
            var attachments: XeroAccountingContracts2.ManualJournals.Attachments { get }
            var history: XeroAccountingContracts2.ManualJournals.History { get }
            func list(
                _ query: XeroAccountingContracts2.ManualJournals.Request.ListQuery,
                _ headers: XeroAccountingContracts2.ManualJournals.Request.ListHeaders
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.ManualJournals
            func updateOrCreate(
                _ query: XeroAccountingContracts2.ManualJournals.Request.UpdateOrCreateQuery,
                _ headers: XeroAccountingContracts2.ManualJournals.Request.UpdateOrCreateHeaders,
                _ request: XeroAccountingContracts2.ManualJournals.Request.UpdateOrCreate
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.ManualJournals
            func create(
                _ query: XeroAccountingContracts2.ManualJournals.Request.CreateQuery,
                _ headers: XeroAccountingContracts2.ManualJournals.Request.CreateHeaders,
                _ request: XeroAccountingContracts2.ManualJournals.Request.Create
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.ManualJournals
            func get(manualJournalId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Accounting.Failure) -> Xero.Accounting.ManualJournals
            func update(
                manualJournalId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroAccountingContracts2.ManualJournals.Request.UpdateHeaders,
                _ request: XeroAccountingContracts2.ManualJournals.Request.Update
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.ManualJournals
        }
    }
}

extension XeroAccountingContracts2.ManualJournals: HTTP.Interface {}

extension XeroAccountingContracts2.ManualJournals.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/ManualJournals"
        HTTP.Query.form(XeroAccountingContracts2.ManualJournals.Request.ListQuery.self)
        HTTP.Header.record(XeroAccountingContracts2.ManualJournals.Request.ListHeaders.self)
    }
}

extension XeroAccountingContracts2.ManualJournals.UpdateOrCreate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api.xro/2.0/ManualJournals"
        HTTP.Query.form(XeroAccountingContracts2.ManualJournals.Request.UpdateOrCreateQuery.self)
        HTTP.Header.record(XeroAccountingContracts2.ManualJournals.Request.UpdateOrCreateHeaders.self)
        HTTP.Body.json(XeroAccountingContracts2.ManualJournals.Request.UpdateOrCreate.self)
    }
}

extension XeroAccountingContracts2.ManualJournals.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api.xro/2.0/ManualJournals"
        HTTP.Query.form(XeroAccountingContracts2.ManualJournals.Request.CreateQuery.self)
        HTTP.Header.record(XeroAccountingContracts2.ManualJournals.Request.CreateHeaders.self)
        HTTP.Body.json(XeroAccountingContracts2.ManualJournals.Request.Create.self)
    }
}

extension XeroAccountingContracts2.ManualJournals.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/ManualJournals"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroAccountingContracts2.ManualJournals.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api.xro/2.0/ManualJournals"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Header.record(XeroAccountingContracts2.ManualJournals.Request.UpdateHeaders.self)
        HTTP.Body.json(XeroAccountingContracts2.ManualJournals.Request.Update.self)
    }
}

extension XeroAccountingContracts2.ManualJournals {
    public enum Request {}
}

extension XeroAccountingContracts2.ManualJournals.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var `where`: String?
        public var order: String?
        public var page: Int64?
        @Named("pageSize")
        public var pageSize: Int64?

        public init(where: String? = nil, order: String? = nil, page: Int64? = nil, pageSize: Int64? = nil) {
            self.`where` = `where`
            self.order = order
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension XeroAccountingContracts2.ManualJournals.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.ifModifiedSince = ifModifiedSince
        }
    }
}

extension XeroAccountingContracts2.ManualJournals.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateOrCreateQuery: Hashable, Sendable, Form.Coded {
        @Named("summarizeErrors")
        public var summarizeErrors: Bool?

        public init(summarizeErrors: Bool? = nil) {
            self.summarizeErrors = summarizeErrors
        }
    }
}

extension XeroAccountingContracts2.ManualJournals.Request {
    public struct UpdateOrCreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts2.ManualJournals.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateOrCreate: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Accounting.Pagination?
        @Named("Warnings")
        public var warnings: [Xero.Accounting.ValidationError]?
        @Named("ManualJournals")
        public var manualJournals: [Xero.Accounting.ManualJournal]?

        public init(pagination: Xero.Accounting.Pagination? = nil, warnings: [Xero.Accounting.ValidationError]? = nil, manualJournals: [Xero.Accounting.ManualJournal]? = nil) {
            self.pagination = pagination
            self.warnings = warnings
            self.manualJournals = manualJournals
        }
    }
}

extension XeroAccountingContracts2.ManualJournals.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("summarizeErrors")
        public var summarizeErrors: Bool?

        public init(summarizeErrors: Bool? = nil) {
            self.summarizeErrors = summarizeErrors
        }
    }
}

extension XeroAccountingContracts2.ManualJournals.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts2.ManualJournals.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Accounting.Pagination?
        @Named("Warnings")
        public var warnings: [Xero.Accounting.ValidationError]?
        @Named("ManualJournals")
        public var manualJournals: [Xero.Accounting.ManualJournal]?

        public init(pagination: Xero.Accounting.Pagination? = nil, warnings: [Xero.Accounting.ValidationError]? = nil, manualJournals: [Xero.Accounting.ManualJournal]? = nil) {
            self.pagination = pagination
            self.warnings = warnings
            self.manualJournals = manualJournals
        }
    }
}

extension XeroAccountingContracts2.ManualJournals.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts2.ManualJournals.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Accounting.Pagination?
        @Named("Warnings")
        public var warnings: [Xero.Accounting.ValidationError]?
        @Named("ManualJournals")
        public var manualJournals: [Xero.Accounting.ManualJournal]?

        public init(pagination: Xero.Accounting.Pagination? = nil, warnings: [Xero.Accounting.ValidationError]? = nil, manualJournals: [Xero.Accounting.ManualJournal]? = nil) {
            self.pagination = pagination
            self.warnings = warnings
            self.manualJournals = manualJournals
        }
    }
}

extension XeroAccountingContracts2.ManualJournals.Request.ListHeaders {
    public static var names: [String] { ["If-Modified-Since"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifModifiedSince: values.ifModifiedSince)
    }

    public var values: Values { .init(ifModifiedSince: ifModifiedSince) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts2.ManualJournals.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.ifModifiedSince = ifModifiedSince
        }
    }
}

extension XeroAccountingContracts2.ManualJournals.Request.UpdateOrCreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts2.ManualJournals.Request.UpdateOrCreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts2.ManualJournals.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts2.ManualJournals.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts2.ManualJournals.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts2.ManualJournals.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
