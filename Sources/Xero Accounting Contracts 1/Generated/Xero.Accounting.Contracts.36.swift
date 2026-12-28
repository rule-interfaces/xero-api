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

extension XeroAccountingContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Items: Items.Interface, Sendable {
        public protocol Interface {
            var history: XeroAccountingContracts1.Items.History { get }
            func list(
                _ query: XeroAccountingContracts1.Items.Request.ListQuery,
                _ headers: XeroAccountingContracts1.Items.Request.ListHeaders
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Items
            func updateOrCreate(
                _ query: XeroAccountingContracts1.Items.Request.UpdateOrCreateQuery,
                _ headers: XeroAccountingContracts1.Items.Request.UpdateOrCreateHeaders,
                _ request: XeroAccountingContracts1.Items.Request.UpdateOrCreate
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Items
            func create(
                _ query: XeroAccountingContracts1.Items.Request.CreateQuery,
                _ headers: XeroAccountingContracts1.Items.Request.CreateHeaders,
                _ request: XeroAccountingContracts1.Items.Request.Create
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Items
            func get(itemId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ query: XeroAccountingContracts1.Items.Request.GetQuery) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Items
            func update(
                itemId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: XeroAccountingContracts1.Items.Request.UpdateQuery,
                _ headers: XeroAccountingContracts1.Items.Request.UpdateHeaders,
                _ request: XeroAccountingContracts1.Items.Request.Update
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Items
            func delete(itemId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Accounting.Failure)
        }
    }
}

extension XeroAccountingContracts1.Items: HTTP.Interface {}

extension XeroAccountingContracts1.Items.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/Items"
        HTTP.Query.form(XeroAccountingContracts1.Items.Request.ListQuery.self)
        HTTP.Header.record(XeroAccountingContracts1.Items.Request.ListHeaders.self)
    }
}

extension XeroAccountingContracts1.Items.UpdateOrCreate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api.xro/2.0/Items"
        HTTP.Query.form(XeroAccountingContracts1.Items.Request.UpdateOrCreateQuery.self)
        HTTP.Header.record(XeroAccountingContracts1.Items.Request.UpdateOrCreateHeaders.self)
        HTTP.Body.json(XeroAccountingContracts1.Items.Request.UpdateOrCreate.self)
    }
}

extension XeroAccountingContracts1.Items.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api.xro/2.0/Items"
        HTTP.Query.form(XeroAccountingContracts1.Items.Request.CreateQuery.self)
        HTTP.Header.record(XeroAccountingContracts1.Items.Request.CreateHeaders.self)
        HTTP.Body.json(XeroAccountingContracts1.Items.Request.Create.self)
    }
}

extension XeroAccountingContracts1.Items.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/Items"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(XeroAccountingContracts1.Items.Request.GetQuery.self)
    }
}

extension XeroAccountingContracts1.Items.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api.xro/2.0/Items"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(XeroAccountingContracts1.Items.Request.UpdateQuery.self)
        HTTP.Header.record(XeroAccountingContracts1.Items.Request.UpdateHeaders.self)
        HTTP.Body.json(XeroAccountingContracts1.Items.Request.Update.self)
    }
}

extension XeroAccountingContracts1.Items.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api.xro/2.0/Items"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroAccountingContracts1.Items {
    public enum Request {}
}

extension XeroAccountingContracts1.Items.Request {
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

extension XeroAccountingContracts1.Items.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.ifModifiedSince = ifModifiedSince
        }
    }
}

extension XeroAccountingContracts1.Items.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateOrCreateQuery: Hashable, Sendable, Form.Coded {
        @Named("summarizeErrors")
        public var summarizeErrors: Bool?
        public var unitdp: Int64?

        public init(summarizeErrors: Bool? = nil, unitdp: Int64? = nil) {
            self.summarizeErrors = summarizeErrors
            self.unitdp = unitdp
        }
    }
}

extension XeroAccountingContracts1.Items.Request {
    public struct UpdateOrCreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts1.Items.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateOrCreate: Hashable, Sendable, JSON.Coded {
        @Named("Items")
        public var items: [Xero.Accounting.Item]?

        public init(items: [Xero.Accounting.Item]? = nil) {
            self.items = items
        }
    }
}

extension XeroAccountingContracts1.Items.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("summarizeErrors")
        public var summarizeErrors: Bool?
        public var unitdp: Int64?

        public init(summarizeErrors: Bool? = nil, unitdp: Int64? = nil) {
            self.summarizeErrors = summarizeErrors
            self.unitdp = unitdp
        }
    }
}

extension XeroAccountingContracts1.Items.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts1.Items.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("Items")
        public var items: [Xero.Accounting.Item]?

        public init(items: [Xero.Accounting.Item]? = nil) {
            self.items = items
        }
    }
}

extension XeroAccountingContracts1.Items.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var unitdp: Int64?

        public init(unitdp: Int64? = nil) {
            self.unitdp = unitdp
        }
    }
}

extension XeroAccountingContracts1.Items.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var unitdp: Int64?

        public init(unitdp: Int64? = nil) {
            self.unitdp = unitdp
        }
    }
}

extension XeroAccountingContracts1.Items.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts1.Items.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("Items")
        public var items: [Xero.Accounting.Item]?

        public init(items: [Xero.Accounting.Item]? = nil) {
            self.items = items
        }
    }
}

extension XeroAccountingContracts1.Items.Request.ListHeaders {
    public static var names: [String] { ["If-Modified-Since"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifModifiedSince: values.ifModifiedSince)
    }

    public var values: Values { .init(ifModifiedSince: ifModifiedSince) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts1.Items.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.ifModifiedSince = ifModifiedSince
        }
    }
}

extension XeroAccountingContracts1.Items.Request.UpdateOrCreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts1.Items.Request.UpdateOrCreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts1.Items.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts1.Items.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts1.Items.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts1.Items.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
