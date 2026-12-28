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

extension XeroAccountingContracts2.Receipts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Attachments: Attachments.Interface, Sendable {
        public protocol Interface {
            func list(receiptId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Attachments
            func get(
                receiptId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                attachmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroAccountingContracts2.Receipts.Attachments.Request.GetReceiptIdAttachmentIdHeaders
            ) async throws(Xero.Accounting.Failure) -> [Byte]
            func get(
                receiptId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                fileName: String,
                _ headers: XeroAccountingContracts2.Receipts.Attachments.Request.GetReceiptIdFileNameHeaders
            ) async throws(Xero.Accounting.Failure) -> [Byte]
            func update(
                receiptId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                fileName: String,
                _ headers: XeroAccountingContracts2.Receipts.Attachments.Request.UpdateHeaders,
                _ request: [Byte]
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Attachments
            func create(
                receiptId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                fileName: String,
                _ headers: XeroAccountingContracts2.Receipts.Attachments.Request.CreateHeaders,
                _ request: [Byte]
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Attachments
        }
    }
}

extension XeroAccountingContracts2.Receipts.Attachments: HTTP.Interface {}

extension XeroAccountingContracts2.Receipts.Attachments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/Receipts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "Attachments"
    }
}

extension XeroAccountingContracts2.Receipts.Attachments.GetReceiptIdAttachmentId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/Receipts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "Attachments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Header.record(XeroAccountingContracts2.Receipts.Attachments.Request.GetReceiptIdAttachmentIdHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Xero.Accounting.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Xero.Accounting.Failure.refusal)
    }
}

extension XeroAccountingContracts2.Receipts.Attachments.GetReceiptIdFileName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/Receipts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "Attachments"
        \.fileName
        HTTP.Header.record(XeroAccountingContracts2.Receipts.Attachments.Request.GetReceiptIdFileNameHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Xero.Accounting.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Xero.Accounting.Failure.refusal)
    }
}

extension XeroAccountingContracts2.Receipts.Attachments.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api.xro/2.0/Receipts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "Attachments"
        \.fileName
        HTTP.Header.record(XeroAccountingContracts2.Receipts.Attachments.Request.UpdateHeaders.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
    }
}

extension XeroAccountingContracts2.Receipts.Attachments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api.xro/2.0/Receipts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "Attachments"
        \.fileName
        HTTP.Header.record(XeroAccountingContracts2.Receipts.Attachments.Request.CreateHeaders.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
    }
}

extension XeroAccountingContracts2.Receipts.Attachments {
    public enum Request {}
}

extension XeroAccountingContracts2.Receipts.Attachments.Request {
    public struct GetReceiptIdAttachmentIdHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentType: String

        public init(contentType: String) {
            self.contentType = contentType
        }
    }
}

extension XeroAccountingContracts2.Receipts.Attachments.Request {
    public struct GetReceiptIdFileNameHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentType: String

        public init(contentType: String) {
            self.contentType = contentType
        }
    }
}

extension XeroAccountingContracts2.Receipts.Attachments.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts2.Receipts.Attachments.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts2.Receipts.Attachments.Request.GetReceiptIdAttachmentIdHeaders {
    public static var names: [String] { ["contentType"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentType: values.contentType)
    }

    public var values: Values { .init(contentType: contentType) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts2.Receipts.Attachments.Request.GetReceiptIdAttachmentIdHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("contentType")
        public var contentType: String

        public init(contentType: String) {
            self.contentType = contentType
        }
    }
}

extension XeroAccountingContracts2.Receipts.Attachments.Request.GetReceiptIdFileNameHeaders {
    public static var names: [String] { ["contentType"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentType: values.contentType)
    }

    public var values: Values { .init(contentType: contentType) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts2.Receipts.Attachments.Request.GetReceiptIdFileNameHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("contentType")
        public var contentType: String

        public init(contentType: String) {
            self.contentType = contentType
        }
    }
}

extension XeroAccountingContracts2.Receipts.Attachments.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts2.Receipts.Attachments.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts2.Receipts.Attachments.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts2.Receipts.Attachments.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
