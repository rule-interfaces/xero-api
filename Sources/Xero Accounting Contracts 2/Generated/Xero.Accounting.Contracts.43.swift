import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Xero_Accounting_Types

extension XeroAccountingContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TaxRates: TaxRates.Interface, Sendable {
        public protocol Interface {
            func list(_ query: XeroAccountingContracts2.TaxRates.Request.ListQuery) async throws(Xero.Accounting.Failure) -> Xero.Accounting.TaxRates
            func update(
                _ headers: XeroAccountingContracts2.TaxRates.Request.UpdateHeaders,
                _ request: XeroAccountingContracts2.TaxRates.Request.Update
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.TaxRates
            func create(
                _ headers: XeroAccountingContracts2.TaxRates.Request.CreateHeaders,
                _ request: XeroAccountingContracts2.TaxRates.Request.Create
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.TaxRates
            func get(taxType: String) async throws(Xero.Accounting.Failure) -> Xero.Accounting.TaxRates
        }
    }
}

extension XeroAccountingContracts2.TaxRates: HTTP.Interface {}

extension XeroAccountingContracts2.TaxRates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/TaxRates"
        HTTP.Query.form(XeroAccountingContracts2.TaxRates.Request.ListQuery.self)
    }
}

extension XeroAccountingContracts2.TaxRates.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api.xro/2.0/TaxRates"
        HTTP.Header.record(XeroAccountingContracts2.TaxRates.Request.UpdateHeaders.self)
        HTTP.Body.json(XeroAccountingContracts2.TaxRates.Request.Update.self)
    }
}

extension XeroAccountingContracts2.TaxRates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api.xro/2.0/TaxRates"
        HTTP.Header.record(XeroAccountingContracts2.TaxRates.Request.CreateHeaders.self)
        HTTP.Body.json(XeroAccountingContracts2.TaxRates.Request.Create.self)
    }
}

extension XeroAccountingContracts2.TaxRates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/TaxRates"
        \.taxType
    }
}

extension XeroAccountingContracts2.TaxRates {
    public enum Request {}
}

extension XeroAccountingContracts2.TaxRates.Request {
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

extension XeroAccountingContracts2.TaxRates.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts2.TaxRates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("TaxRates")
        public var taxRates: [Xero.Accounting.TaxRate]?

        public init(taxRates: [Xero.Accounting.TaxRate]? = nil) {
            self.taxRates = taxRates
        }
    }
}

extension XeroAccountingContracts2.TaxRates.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts2.TaxRates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("TaxRates")
        public var taxRates: [Xero.Accounting.TaxRate]?

        public init(taxRates: [Xero.Accounting.TaxRate]? = nil) {
            self.taxRates = taxRates
        }
    }
}

extension XeroAccountingContracts2.TaxRates.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts2.TaxRates.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts2.TaxRates.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts2.TaxRates.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
