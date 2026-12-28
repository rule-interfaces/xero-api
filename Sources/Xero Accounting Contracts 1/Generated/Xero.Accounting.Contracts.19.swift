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
public import Xero_Accounting_Types

extension XeroAccountingContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ContactGroups: ContactGroups.Interface, Sendable {
        public protocol Interface {
            var contacts: XeroAccountingContracts1.ContactGroups.Contacts { get }
            func list(_ query: XeroAccountingContracts1.ContactGroups.Request.ListQuery) async throws(Xero.Accounting.Failure) -> Xero.Accounting.ContactGroups
            func create(
                _ headers: XeroAccountingContracts1.ContactGroups.Request.CreateHeaders,
                _ request: XeroAccountingContracts1.ContactGroups.Request.Create
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.ContactGroups
            func get(contactGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Accounting.Failure) -> Xero.Accounting.ContactGroups
            func update(
                contactGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroAccountingContracts1.ContactGroups.Request.UpdateHeaders,
                _ request: XeroAccountingContracts1.ContactGroups.Request.Update
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.ContactGroups
        }
    }
}

extension XeroAccountingContracts1.ContactGroups: HTTP.Interface {}

extension XeroAccountingContracts1.ContactGroups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/ContactGroups"
        HTTP.Query.form(XeroAccountingContracts1.ContactGroups.Request.ListQuery.self)
    }
}

extension XeroAccountingContracts1.ContactGroups.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api.xro/2.0/ContactGroups"
        HTTP.Header.record(XeroAccountingContracts1.ContactGroups.Request.CreateHeaders.self)
        HTTP.Body.json(XeroAccountingContracts1.ContactGroups.Request.Create.self)
    }
}

extension XeroAccountingContracts1.ContactGroups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/ContactGroups"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroAccountingContracts1.ContactGroups.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api.xro/2.0/ContactGroups"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Header.record(XeroAccountingContracts1.ContactGroups.Request.UpdateHeaders.self)
        HTTP.Body.json(XeroAccountingContracts1.ContactGroups.Request.Update.self)
    }
}

extension XeroAccountingContracts1.ContactGroups {
    public enum Request {}
}

extension XeroAccountingContracts1.ContactGroups.Request {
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

extension XeroAccountingContracts1.ContactGroups.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts1.ContactGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("ContactGroups")
        public var contactGroups: [Xero.Accounting.ContactGroup]?

        public init(contactGroups: [Xero.Accounting.ContactGroup]? = nil) {
            self.contactGroups = contactGroups
        }
    }
}

extension XeroAccountingContracts1.ContactGroups.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts1.ContactGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("ContactGroups")
        public var contactGroups: [Xero.Accounting.ContactGroup]?

        public init(contactGroups: [Xero.Accounting.ContactGroup]? = nil) {
            self.contactGroups = contactGroups
        }
    }
}

extension XeroAccountingContracts1.ContactGroups.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts1.ContactGroups.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts1.ContactGroups.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts1.ContactGroups.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
