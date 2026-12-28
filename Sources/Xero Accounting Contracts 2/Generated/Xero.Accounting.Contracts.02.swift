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

extension XeroAccountingContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LinkedTransactions: LinkedTransactions.Interface, Sendable {
        public protocol Interface {
            func list(_ query: XeroAccountingContracts2.LinkedTransactions.Request.ListQuery) async throws(Xero.Accounting.Failure) -> Xero.Accounting.LinkedTransactions
            func create(
                _ headers: XeroAccountingContracts2.LinkedTransactions.Request.CreateHeaders,
                _ request: XeroAccountingContracts2.LinkedTransactions.Request.Create
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.LinkedTransactions
            func get(linkedTransactionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Accounting.Failure) -> Xero.Accounting.LinkedTransactions
            func update(
                linkedTransactionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroAccountingContracts2.LinkedTransactions.Request.UpdateHeaders,
                _ request: XeroAccountingContracts2.LinkedTransactions.Request.Update
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.LinkedTransactions
            func delete(linkedTransactionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Accounting.Failure)
        }
    }
}

extension XeroAccountingContracts2.LinkedTransactions: HTTP.Interface {}

extension XeroAccountingContracts2.LinkedTransactions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/LinkedTransactions"
        HTTP.Query.form(XeroAccountingContracts2.LinkedTransactions.Request.ListQuery.self)
    }
}

extension XeroAccountingContracts2.LinkedTransactions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api.xro/2.0/LinkedTransactions"
        HTTP.Header.record(XeroAccountingContracts2.LinkedTransactions.Request.CreateHeaders.self)
        HTTP.Body.json(XeroAccountingContracts2.LinkedTransactions.Request.Create.self)
    }
}

extension XeroAccountingContracts2.LinkedTransactions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/LinkedTransactions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroAccountingContracts2.LinkedTransactions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api.xro/2.0/LinkedTransactions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Header.record(XeroAccountingContracts2.LinkedTransactions.Request.UpdateHeaders.self)
        HTTP.Body.json(XeroAccountingContracts2.LinkedTransactions.Request.Update.self)
    }
}

extension XeroAccountingContracts2.LinkedTransactions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api.xro/2.0/LinkedTransactions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroAccountingContracts2.LinkedTransactions {
    public enum Request {}
}

extension XeroAccountingContracts2.LinkedTransactions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        @Named("LinkedTransactionID")
        public var linkedTransactionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("SourceTransactionID")
        public var sourceTransactionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("ContactID")
        public var contactId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("Status")
        public var status: String?
        @Named("TargetTransactionID")
        public var targetTransactionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            page: Int64? = nil,
            linkedTransactionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            sourceTransactionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            contactId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            status: String? = nil,
            targetTransactionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.page = page
            self.linkedTransactionId = linkedTransactionId
            self.sourceTransactionId = sourceTransactionId
            self.contactId = contactId
            self.status = status
            self.targetTransactionId = targetTransactionId
        }
    }
}

extension XeroAccountingContracts2.LinkedTransactions.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts2.LinkedTransactions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("SourceTransactionID")
        public var sourceTransactionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("SourceLineItemID")
        public var sourceLineItemId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("ContactID")
        public var contactId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("TargetTransactionID")
        public var targetTransactionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("TargetLineItemID")
        public var targetLineItemId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("LinkedTransactionID")
        public var linkedTransactionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("Status")
        public var status: XeroAccountingContracts2.LinkedTransactions.Request.Create.Status?
        @Named("Type")
        public var type: String?
        @Named("UpdatedDateUTC")
        public var updatedDateUtc: String?
        @Named("SourceTransactionTypeCode")
        public var sourceTransactionTypeCode: XeroAccountingContracts2.LinkedTransactions.Request.Create.SourceTransactionTypeCode?
        @Named("ValidationErrors")
        public var validationErrors: [Xero.Accounting.ValidationError]?

        public init(
            sourceTransactionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            sourceLineItemId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            contactId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            targetTransactionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            targetLineItemId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            linkedTransactionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            status: XeroAccountingContracts2.LinkedTransactions.Request.Create.Status? = nil,
            type: String? = nil,
            updatedDateUtc: String? = nil,
            sourceTransactionTypeCode: XeroAccountingContracts2.LinkedTransactions.Request.Create.SourceTransactionTypeCode? = nil,
            validationErrors: [Xero.Accounting.ValidationError]? = nil
        ) {
            self.sourceTransactionId = sourceTransactionId
            self.sourceLineItemId = sourceLineItemId
            self.contactId = contactId
            self.targetTransactionId = targetTransactionId
            self.targetLineItemId = targetLineItemId
            self.linkedTransactionId = linkedTransactionId
            self.status = status
            self.type = type
            self.updatedDateUtc = updatedDateUtc
            self.sourceTransactionTypeCode = sourceTransactionTypeCode
            self.validationErrors = validationErrors
        }
    }
}

extension XeroAccountingContracts2.LinkedTransactions.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts2.LinkedTransactions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("LinkedTransactions")
        public var linkedTransactions: [Xero.Accounting.LinkedTransaction]?

        public init(linkedTransactions: [Xero.Accounting.LinkedTransaction]? = nil) {
            self.linkedTransactions = linkedTransactions
        }
    }
}

extension XeroAccountingContracts2.LinkedTransactions.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts2.LinkedTransactions.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts2.LinkedTransactions.Request.Create.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APPROVED": .approved
            case "DRAFT": .draft
            case "ONDRAFT": .ondraft
            case "BILLED": .billed
            case "VOIDED": .voided
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "APPROVED"
        case .draft: "DRAFT"
        case .ondraft: "ONDRAFT"
        case .billed: "BILLED"
        case .voided: "VOIDED"
        case .other(let value): value
        }
    }
}

extension XeroAccountingContracts2.LinkedTransactions.Request.Create.SourceTransactionTypeCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACCPAY": .accpay
            case "SPEND": .spend
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accpay: "ACCPAY"
        case .spend: "SPEND"
        case .other(let value): value
        }
    }
}

extension XeroAccountingContracts2.LinkedTransactions.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case draft
        case ondraft
        case billed
        case voided
        case other(String)
    }
}

extension XeroAccountingContracts2.LinkedTransactions.Request.Create {
    public enum SourceTransactionTypeCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accpay
        case spend
        case other(String)
    }
}

extension XeroAccountingContracts2.LinkedTransactions.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts2.LinkedTransactions.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
