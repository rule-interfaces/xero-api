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

extension XeroAccountingContracts2.Quotes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Attachments: Attachments.Interface, Sendable {
        public protocol Interface {
            func list(quoteId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Attachments
            func get(
                quoteId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                attachmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroAccountingContracts2.Quotes.Attachments.Request.GetQuoteIdAttachmentIdHeaders
            ) async throws(Xero.Accounting.Failure) -> [Byte]
            func get(
                quoteId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                fileName: String,
                _ headers: XeroAccountingContracts2.Quotes.Attachments.Request.GetQuoteIdFileNameHeaders
            ) async throws(Xero.Accounting.Failure) -> [Byte]
            func update(
                quoteId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                fileName: String,
                _ headers: XeroAccountingContracts2.Quotes.Attachments.Request.UpdateHeaders,
                _ request: [Byte]
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Attachments
            func create(
                quoteId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                fileName: String,
                _ headers: XeroAccountingContracts2.Quotes.Attachments.Request.CreateHeaders,
                _ request: [Byte]
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Attachments
        }
    }
}

extension XeroAccountingContracts2.Quotes.Attachments: HTTP.Interface {}

extension XeroAccountingContracts2.Quotes.Attachments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/Quotes"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "Attachments"
    }
}

extension XeroAccountingContracts2.Quotes.Attachments.GetQuoteIdAttachmentId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/Quotes"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "Attachments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Header.record(XeroAccountingContracts2.Quotes.Attachments.Request.GetQuoteIdAttachmentIdHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Xero.Accounting.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Xero.Accounting.Failure.refusal)
    }
}

extension XeroAccountingContracts2.Quotes.Attachments.GetQuoteIdFileName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/Quotes"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "Attachments"
        \.fileName
        HTTP.Header.record(XeroAccountingContracts2.Quotes.Attachments.Request.GetQuoteIdFileNameHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Xero.Accounting.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Xero.Accounting.Failure.refusal)
    }
}

extension XeroAccountingContracts2.Quotes.Attachments.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api.xro/2.0/Quotes"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "Attachments"
        \.fileName
        HTTP.Header.record(XeroAccountingContracts2.Quotes.Attachments.Request.UpdateHeaders.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
    }
}

extension XeroAccountingContracts2.Quotes.Attachments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api.xro/2.0/Quotes"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "Attachments"
        \.fileName
        HTTP.Header.record(XeroAccountingContracts2.Quotes.Attachments.Request.CreateHeaders.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
    }
}

extension XeroAccountingContracts2.Quotes.Attachments {
    public enum Request {}
}

extension XeroAccountingContracts2.Quotes.Attachments.Request {
    public struct GetQuoteIdAttachmentIdHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentType: String

        public init(contentType: String) {
            self.contentType = contentType
        }
    }
}

extension XeroAccountingContracts2.Quotes.Attachments.Request {
    public struct GetQuoteIdFileNameHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentType: String

        public init(contentType: String) {
            self.contentType = contentType
        }
    }
}

extension XeroAccountingContracts2.Quotes.Attachments.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts2.Quotes.Attachments.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts2.Quotes.Attachments.Request.GetQuoteIdAttachmentIdHeaders {
    public static var names: [String] { ["contentType"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentType: values.contentType)
    }

    public var values: Values { .init(contentType: contentType) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts2.Quotes.Attachments.Request.GetQuoteIdAttachmentIdHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("contentType")
        public var contentType: String

        public init(contentType: String) {
            self.contentType = contentType
        }
    }
}

extension XeroAccountingContracts2.Quotes.Attachments.Request.GetQuoteIdFileNameHeaders {
    public static var names: [String] { ["contentType"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentType: values.contentType)
    }

    public var values: Values { .init(contentType: contentType) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts2.Quotes.Attachments.Request.GetQuoteIdFileNameHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("contentType")
        public var contentType: String

        public init(contentType: String) {
            self.contentType = contentType
        }
    }
}

extension XeroAccountingContracts2.Quotes.Attachments.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts2.Quotes.Attachments.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts2.Quotes.Attachments.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts2.Quotes.Attachments.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
