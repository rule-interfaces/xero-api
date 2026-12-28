public import Byte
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
public import HTTP_Router_Reply
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562
public import Xero_Accounting_Types

extension XeroAccountingContracts1.BankTransactions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Attachments: Attachments.Interface, Sendable {
        public protocol Interface {
            func list(bankTransactionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Attachments
            func get(
                bankTransactionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                attachmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroAccountingContracts1.BankTransactions.Attachments.Request.GetBankTransactionIdAttachmentIdHeaders
            ) async throws(Xero.Accounting.Failure) -> [Byte]
            func get(
                bankTransactionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                fileName: String,
                _ headers: XeroAccountingContracts1.BankTransactions.Attachments.Request.GetBankTransactionIdFileNameHeaders
            ) async throws(Xero.Accounting.Failure) -> [Byte]
            func update(
                bankTransactionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                fileName: String,
                _ headers: XeroAccountingContracts1.BankTransactions.Attachments.Request.UpdateHeaders,
                _ request: [Byte]
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Attachments
            func create(
                bankTransactionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                fileName: String,
                _ headers: XeroAccountingContracts1.BankTransactions.Attachments.Request.CreateHeaders,
                _ request: [Byte]
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Attachments
        }
    }
}

extension XeroAccountingContracts1.BankTransactions.Attachments: HTTP.Interface {}

extension XeroAccountingContracts1.BankTransactions.Attachments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/BankTransactions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "Attachments"
    }
}

extension XeroAccountingContracts1.BankTransactions.Attachments.GetBankTransactionIdAttachmentId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/BankTransactions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "Attachments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Header.record(XeroAccountingContracts1.BankTransactions.Attachments.Request.GetBankTransactionIdAttachmentIdHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Xero.Accounting.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Xero.Accounting.Failure.refusal)
    }
}

extension XeroAccountingContracts1.BankTransactions.Attachments.GetBankTransactionIdFileName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/BankTransactions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "Attachments"
        \.fileName
        HTTP.Header.record(XeroAccountingContracts1.BankTransactions.Attachments.Request.GetBankTransactionIdFileNameHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Xero.Accounting.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Xero.Accounting.Failure.refusal)
    }
}

extension XeroAccountingContracts1.BankTransactions.Attachments.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api.xro/2.0/BankTransactions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "Attachments"
        \.fileName
        HTTP.Header.record(XeroAccountingContracts1.BankTransactions.Attachments.Request.UpdateHeaders.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
    }
}

extension XeroAccountingContracts1.BankTransactions.Attachments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api.xro/2.0/BankTransactions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "Attachments"
        \.fileName
        HTTP.Header.record(XeroAccountingContracts1.BankTransactions.Attachments.Request.CreateHeaders.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
    }
}

extension XeroAccountingContracts1.BankTransactions.Attachments {
    public enum Request {}
}

extension XeroAccountingContracts1.BankTransactions.Attachments.Request {
    public struct GetBankTransactionIdAttachmentIdHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentType: String

        public init(contentType: String) {
            self.contentType = contentType
        }
    }
}

extension XeroAccountingContracts1.BankTransactions.Attachments.Request {
    public struct GetBankTransactionIdFileNameHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentType: String

        public init(contentType: String) {
            self.contentType = contentType
        }
    }
}

extension XeroAccountingContracts1.BankTransactions.Attachments.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts1.BankTransactions.Attachments.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts1.BankTransactions.Attachments.Request.GetBankTransactionIdAttachmentIdHeaders {
    public static var names: [String] { ["contentType"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentType: values.contentType)
    }

    public var values: Values { .init(contentType: contentType) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts1.BankTransactions.Attachments.Request.GetBankTransactionIdAttachmentIdHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("contentType")
        public var contentType: String

        public init(contentType: String) {
            self.contentType = contentType
        }
    }
}

extension XeroAccountingContracts1.BankTransactions.Attachments.Request.GetBankTransactionIdFileNameHeaders {
    public static var names: [String] { ["contentType"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentType: values.contentType)
    }

    public var values: Values { .init(contentType: contentType) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts1.BankTransactions.Attachments.Request.GetBankTransactionIdFileNameHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("contentType")
        public var contentType: String

        public init(contentType: String) {
            self.contentType = contentType
        }
    }
}

extension XeroAccountingContracts1.BankTransactions.Attachments.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts1.BankTransactions.Attachments.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts1.BankTransactions.Attachments.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts1.BankTransactions.Attachments.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
