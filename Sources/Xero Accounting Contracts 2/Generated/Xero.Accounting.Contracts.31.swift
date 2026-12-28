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
    public struct RepeatingInvoices: RepeatingInvoices.Interface, Sendable {
        public protocol Interface {
            var attachments: XeroAccountingContracts2.RepeatingInvoices.Attachments { get }
            var history: XeroAccountingContracts2.RepeatingInvoices.History { get }
            func list(_ query: XeroAccountingContracts2.RepeatingInvoices.Request.ListQuery) async throws(Xero.Accounting.Failure) -> Xero.Accounting.RepeatingInvoices
            func updateOrCreate(
                _ query: XeroAccountingContracts2.RepeatingInvoices.Request.UpdateOrCreateQuery,
                _ headers: XeroAccountingContracts2.RepeatingInvoices.Request.UpdateOrCreateHeaders,
                _ request: XeroAccountingContracts2.RepeatingInvoices.Request.UpdateOrCreate
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.RepeatingInvoices
            func create(
                _ query: XeroAccountingContracts2.RepeatingInvoices.Request.CreateQuery,
                _ headers: XeroAccountingContracts2.RepeatingInvoices.Request.CreateHeaders,
                _ request: XeroAccountingContracts2.RepeatingInvoices.Request.Create
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.RepeatingInvoices
            func get(repeatingInvoiceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Accounting.Failure) -> Xero.Accounting.RepeatingInvoices
            func update(
                repeatingInvoiceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroAccountingContracts2.RepeatingInvoices.Request.UpdateHeaders,
                _ request: XeroAccountingContracts2.RepeatingInvoices.Request.Update
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.RepeatingInvoices
        }
    }
}

extension XeroAccountingContracts2.RepeatingInvoices: HTTP.Interface {}

extension XeroAccountingContracts2.RepeatingInvoices.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/RepeatingInvoices"
        HTTP.Query.form(XeroAccountingContracts2.RepeatingInvoices.Request.ListQuery.self)
    }
}

extension XeroAccountingContracts2.RepeatingInvoices.UpdateOrCreate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api.xro/2.0/RepeatingInvoices"
        HTTP.Query.form(XeroAccountingContracts2.RepeatingInvoices.Request.UpdateOrCreateQuery.self)
        HTTP.Header.record(XeroAccountingContracts2.RepeatingInvoices.Request.UpdateOrCreateHeaders.self)
        HTTP.Body.json(XeroAccountingContracts2.RepeatingInvoices.Request.UpdateOrCreate.self)
    }
}

extension XeroAccountingContracts2.RepeatingInvoices.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api.xro/2.0/RepeatingInvoices"
        HTTP.Query.form(XeroAccountingContracts2.RepeatingInvoices.Request.CreateQuery.self)
        HTTP.Header.record(XeroAccountingContracts2.RepeatingInvoices.Request.CreateHeaders.self)
        HTTP.Body.json(XeroAccountingContracts2.RepeatingInvoices.Request.Create.self)
    }
}

extension XeroAccountingContracts2.RepeatingInvoices.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/RepeatingInvoices"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroAccountingContracts2.RepeatingInvoices.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api.xro/2.0/RepeatingInvoices"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Header.record(XeroAccountingContracts2.RepeatingInvoices.Request.UpdateHeaders.self)
        HTTP.Body.json(XeroAccountingContracts2.RepeatingInvoices.Request.Update.self)
    }
}

extension XeroAccountingContracts2.RepeatingInvoices {
    public enum Request {}
}

extension XeroAccountingContracts2.RepeatingInvoices.Request {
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

extension XeroAccountingContracts2.RepeatingInvoices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateOrCreateQuery: Hashable, Sendable, Form.Coded {
        @Named("summarizeErrors")
        public var summarizeErrors: Bool?

        public init(summarizeErrors: Bool? = nil) {
            self.summarizeErrors = summarizeErrors
        }
    }
}

extension XeroAccountingContracts2.RepeatingInvoices.Request {
    public struct UpdateOrCreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts2.RepeatingInvoices.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateOrCreate: Hashable, Sendable, JSON.Coded {
        @Named("RepeatingInvoices")
        public var repeatingInvoices: [Xero.Accounting.RepeatingInvoice]?

        public init(repeatingInvoices: [Xero.Accounting.RepeatingInvoice]? = nil) {
            self.repeatingInvoices = repeatingInvoices
        }
    }
}

extension XeroAccountingContracts2.RepeatingInvoices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("summarizeErrors")
        public var summarizeErrors: Bool?

        public init(summarizeErrors: Bool? = nil) {
            self.summarizeErrors = summarizeErrors
        }
    }
}

extension XeroAccountingContracts2.RepeatingInvoices.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts2.RepeatingInvoices.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("RepeatingInvoices")
        public var repeatingInvoices: [Xero.Accounting.RepeatingInvoice]?

        public init(repeatingInvoices: [Xero.Accounting.RepeatingInvoice]? = nil) {
            self.repeatingInvoices = repeatingInvoices
        }
    }
}

extension XeroAccountingContracts2.RepeatingInvoices.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts2.RepeatingInvoices.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("RepeatingInvoices")
        public var repeatingInvoices: [Xero.Accounting.RepeatingInvoice]?

        public init(repeatingInvoices: [Xero.Accounting.RepeatingInvoice]? = nil) {
            self.repeatingInvoices = repeatingInvoices
        }
    }
}

extension XeroAccountingContracts2.RepeatingInvoices.Request.UpdateOrCreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts2.RepeatingInvoices.Request.UpdateOrCreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts2.RepeatingInvoices.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts2.RepeatingInvoices.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts2.RepeatingInvoices.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts2.RepeatingInvoices.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
