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
    public struct Receipts: Receipts.Interface, Sendable {
        public protocol Interface {
            var attachments: XeroAccountingContracts2.Receipts.Attachments { get }
            var history: XeroAccountingContracts2.Receipts.History { get }
            func list(
                _ query: XeroAccountingContracts2.Receipts.Request.ListQuery,
                _ headers: XeroAccountingContracts2.Receipts.Request.ListHeaders
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Receipts
            func create(
                _ query: XeroAccountingContracts2.Receipts.Request.CreateQuery,
                _ headers: XeroAccountingContracts2.Receipts.Request.CreateHeaders,
                _ request: XeroAccountingContracts2.Receipts.Request.Create
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Receipts
            func get(receiptId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ query: XeroAccountingContracts2.Receipts.Request.GetQuery) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Receipts
            func update(
                receiptId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: XeroAccountingContracts2.Receipts.Request.UpdateQuery,
                _ headers: XeroAccountingContracts2.Receipts.Request.UpdateHeaders,
                _ request: XeroAccountingContracts2.Receipts.Request.Update
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Receipts
        }
    }
}

extension XeroAccountingContracts2.Receipts: HTTP.Interface {}

extension XeroAccountingContracts2.Receipts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/Receipts"
        HTTP.Query.form(XeroAccountingContracts2.Receipts.Request.ListQuery.self)
        HTTP.Header.record(XeroAccountingContracts2.Receipts.Request.ListHeaders.self)
    }
}

extension XeroAccountingContracts2.Receipts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api.xro/2.0/Receipts"
        HTTP.Query.form(XeroAccountingContracts2.Receipts.Request.CreateQuery.self)
        HTTP.Header.record(XeroAccountingContracts2.Receipts.Request.CreateHeaders.self)
        HTTP.Body.json(XeroAccountingContracts2.Receipts.Request.Create.self)
    }
}

extension XeroAccountingContracts2.Receipts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/Receipts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(XeroAccountingContracts2.Receipts.Request.GetQuery.self)
    }
}

extension XeroAccountingContracts2.Receipts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api.xro/2.0/Receipts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(XeroAccountingContracts2.Receipts.Request.UpdateQuery.self)
        HTTP.Header.record(XeroAccountingContracts2.Receipts.Request.UpdateHeaders.self)
        HTTP.Body.json(XeroAccountingContracts2.Receipts.Request.Update.self)
    }
}

extension XeroAccountingContracts2.Receipts {
    public enum Request {}
}

extension XeroAccountingContracts2.Receipts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var `where`: String?
        public var order: String?
        public var unitdp: Int64?

        public init(where: String? = nil, order: String? = nil, unitdp: Int64? = nil) {
            self.`where` = `where`
            self.order = order
            self.unitdp = unitdp
        }
    }
}

extension XeroAccountingContracts2.Receipts.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.ifModifiedSince = ifModifiedSince
        }
    }
}

extension XeroAccountingContracts2.Receipts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var unitdp: Int64?

        public init(unitdp: Int64? = nil) {
            self.unitdp = unitdp
        }
    }
}

extension XeroAccountingContracts2.Receipts.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts2.Receipts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("Receipts")
        public var receipts: [Xero.Accounting.Receipt]?

        public init(receipts: [Xero.Accounting.Receipt]? = nil) {
            self.receipts = receipts
        }
    }
}

extension XeroAccountingContracts2.Receipts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var unitdp: Int64?

        public init(unitdp: Int64? = nil) {
            self.unitdp = unitdp
        }
    }
}

extension XeroAccountingContracts2.Receipts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var unitdp: Int64?

        public init(unitdp: Int64? = nil) {
            self.unitdp = unitdp
        }
    }
}

extension XeroAccountingContracts2.Receipts.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts2.Receipts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("Receipts")
        public var receipts: [Xero.Accounting.Receipt]?

        public init(receipts: [Xero.Accounting.Receipt]? = nil) {
            self.receipts = receipts
        }
    }
}

extension XeroAccountingContracts2.Receipts.Request.ListHeaders {
    public static var names: [String] { ["If-Modified-Since"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifModifiedSince: values.ifModifiedSince)
    }

    public var values: Values { .init(ifModifiedSince: ifModifiedSince) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts2.Receipts.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.ifModifiedSince = ifModifiedSince
        }
    }
}

extension XeroAccountingContracts2.Receipts.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts2.Receipts.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts2.Receipts.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts2.Receipts.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
