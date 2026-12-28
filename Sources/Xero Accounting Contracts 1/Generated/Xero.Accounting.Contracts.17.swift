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
    public struct Contacts: Contacts.Interface, Sendable {
        public protocol Interface {
            var attachments: XeroAccountingContracts1.Contacts.Attachments { get }
            var cisSettings: XeroAccountingContracts1.Contacts.CISSettings { get }
            var history: XeroAccountingContracts1.Contacts.History { get }
            func list(
                _ query: XeroAccountingContracts1.Contacts.Request.ListQuery,
                _ headers: XeroAccountingContracts1.Contacts.Request.ListHeaders
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Contacts
            func updateOrCreate(
                _ query: XeroAccountingContracts1.Contacts.Request.UpdateOrCreateQuery,
                _ headers: XeroAccountingContracts1.Contacts.Request.UpdateOrCreateHeaders,
                _ request: XeroAccountingContracts1.Contacts.Request.UpdateOrCreate
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Contacts
            func create(
                _ query: XeroAccountingContracts1.Contacts.Request.CreateQuery,
                _ headers: XeroAccountingContracts1.Contacts.Request.CreateHeaders,
                _ request: XeroAccountingContracts1.Contacts.Request.Create
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Contacts
            func get(contactNumber: String) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Contacts
            func get(contactId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Contacts
            func update(
                contactId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroAccountingContracts1.Contacts.Request.UpdateHeaders,
                _ request: XeroAccountingContracts1.Contacts.Request.Update
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Contacts
        }
    }
}

extension XeroAccountingContracts1.Contacts: HTTP.Interface {}

extension XeroAccountingContracts1.Contacts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/Contacts"
        HTTP.Query.form(XeroAccountingContracts1.Contacts.Request.ListQuery.self)
        HTTP.Header.record(XeroAccountingContracts1.Contacts.Request.ListHeaders.self)
    }
}

extension XeroAccountingContracts1.Contacts.UpdateOrCreate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api.xro/2.0/Contacts"
        HTTP.Query.form(XeroAccountingContracts1.Contacts.Request.UpdateOrCreateQuery.self)
        HTTP.Header.record(XeroAccountingContracts1.Contacts.Request.UpdateOrCreateHeaders.self)
        HTTP.Body.json(XeroAccountingContracts1.Contacts.Request.UpdateOrCreate.self)
    }
}

extension XeroAccountingContracts1.Contacts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api.xro/2.0/Contacts"
        HTTP.Query.form(XeroAccountingContracts1.Contacts.Request.CreateQuery.self)
        HTTP.Header.record(XeroAccountingContracts1.Contacts.Request.CreateHeaders.self)
        HTTP.Body.json(XeroAccountingContracts1.Contacts.Request.Create.self)
    }
}

extension XeroAccountingContracts1.Contacts.GetContactNumber: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/Contacts"
        \.contactNumber
    }
}

extension XeroAccountingContracts1.Contacts.GetContactId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/Contacts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroAccountingContracts1.Contacts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api.xro/2.0/Contacts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Header.record(XeroAccountingContracts1.Contacts.Request.UpdateHeaders.self)
        HTTP.Body.json(XeroAccountingContracts1.Contacts.Request.Update.self)
    }
}

extension XeroAccountingContracts1.Contacts {
    public enum Request {}
}

extension XeroAccountingContracts1.Contacts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var `where`: String?
        public var order: String?
        @Named("IDs")
        public var ids: Xero.Accounting.Joined<Coder::Coder.Text<IETF.RFC.`9562`.UUID>>?
        public var page: Int64?
        @Named("includeArchived")
        public var includeArchived: Bool?
        @Named("summaryOnly")
        public var summaryOnly: Bool?
        @Named("searchTerm")
        public var searchTerm: String?
        @Named("pageSize")
        public var pageSize: Int64?

        public init(
            where: String? = nil,
            order: String? = nil,
            ids: Xero.Accounting.Joined<Coder::Coder.Text<IETF.RFC.`9562`.UUID>>? = nil,
            page: Int64? = nil,
            includeArchived: Bool? = nil,
            summaryOnly: Bool? = nil,
            searchTerm: String? = nil,
            pageSize: Int64? = nil
        ) {
            self.`where` = `where`
            self.order = order
            self.ids = ids
            self.page = page
            self.includeArchived = includeArchived
            self.summaryOnly = summaryOnly
            self.searchTerm = searchTerm
            self.pageSize = pageSize
        }
    }
}

extension XeroAccountingContracts1.Contacts.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.ifModifiedSince = ifModifiedSince
        }
    }
}

extension XeroAccountingContracts1.Contacts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateOrCreateQuery: Hashable, Sendable, Form.Coded {
        @Named("summarizeErrors")
        public var summarizeErrors: Bool?

        public init(summarizeErrors: Bool? = nil) {
            self.summarizeErrors = summarizeErrors
        }
    }
}

extension XeroAccountingContracts1.Contacts.Request {
    public struct UpdateOrCreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts1.Contacts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateOrCreate: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Accounting.Pagination?
        @Named("Warnings")
        public var warnings: [Xero.Accounting.ValidationError]?
        @Named("Contacts")
        public var contacts: [Xero.Accounting.Contact]?

        public init(pagination: Xero.Accounting.Pagination? = nil, warnings: [Xero.Accounting.ValidationError]? = nil, contacts: [Xero.Accounting.Contact]? = nil) {
            self.pagination = pagination
            self.warnings = warnings
            self.contacts = contacts
        }
    }
}

extension XeroAccountingContracts1.Contacts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("summarizeErrors")
        public var summarizeErrors: Bool?

        public init(summarizeErrors: Bool? = nil) {
            self.summarizeErrors = summarizeErrors
        }
    }
}

extension XeroAccountingContracts1.Contacts.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts1.Contacts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Accounting.Pagination?
        @Named("Warnings")
        public var warnings: [Xero.Accounting.ValidationError]?
        @Named("Contacts")
        public var contacts: [Xero.Accounting.Contact]?

        public init(pagination: Xero.Accounting.Pagination? = nil, warnings: [Xero.Accounting.ValidationError]? = nil, contacts: [Xero.Accounting.Contact]? = nil) {
            self.pagination = pagination
            self.warnings = warnings
            self.contacts = contacts
        }
    }
}

extension XeroAccountingContracts1.Contacts.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts1.Contacts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Accounting.Pagination?
        @Named("Warnings")
        public var warnings: [Xero.Accounting.ValidationError]?
        @Named("Contacts")
        public var contacts: [Xero.Accounting.Contact]?

        public init(pagination: Xero.Accounting.Pagination? = nil, warnings: [Xero.Accounting.ValidationError]? = nil, contacts: [Xero.Accounting.Contact]? = nil) {
            self.pagination = pagination
            self.warnings = warnings
            self.contacts = contacts
        }
    }
}

extension XeroAccountingContracts1.Contacts.Request.ListHeaders {
    public static var names: [String] { ["If-Modified-Since"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifModifiedSince: values.ifModifiedSince)
    }

    public var values: Values { .init(ifModifiedSince: ifModifiedSince) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts1.Contacts.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.ifModifiedSince = ifModifiedSince
        }
    }
}

extension XeroAccountingContracts1.Contacts.Request.UpdateOrCreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts1.Contacts.Request.UpdateOrCreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts1.Contacts.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts1.Contacts.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts1.Contacts.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts1.Contacts.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
