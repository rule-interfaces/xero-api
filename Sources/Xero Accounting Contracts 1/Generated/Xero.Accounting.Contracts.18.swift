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

extension XeroAccountingContracts1.ContactGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Contacts: Contacts.Interface, Sendable {
        public protocol Interface {
            func create(
                contactGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroAccountingContracts1.ContactGroups.Contacts.Request.CreateHeaders,
                _ request: XeroAccountingContracts1.ContactGroups.Contacts.Request.Create
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Contacts
            func delete(contactGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Accounting.Failure)
            func delete(contactGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, contactId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Accounting.Failure)
        }
    }
}

extension XeroAccountingContracts1.ContactGroups.Contacts: HTTP.Interface {}

extension XeroAccountingContracts1.ContactGroups.Contacts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api.xro/2.0/ContactGroups"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "Contacts"
        HTTP.Header.record(XeroAccountingContracts1.ContactGroups.Contacts.Request.CreateHeaders.self)
        HTTP.Body.json(XeroAccountingContracts1.ContactGroups.Contacts.Request.Create.self)
    }
}

extension XeroAccountingContracts1.ContactGroups.Contacts.DeleteContactGroupId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api.xro/2.0/ContactGroups"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "Contacts"
    }
}

extension XeroAccountingContracts1.ContactGroups.Contacts.DeleteContactGroupIdContactId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api.xro/2.0/ContactGroups"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "Contacts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroAccountingContracts1.ContactGroups.Contacts {
    public enum Request {}
}

extension XeroAccountingContracts1.ContactGroups.Contacts.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts1.ContactGroups.Contacts.Request {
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

extension XeroAccountingContracts1.ContactGroups.Contacts.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts1.ContactGroups.Contacts.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
