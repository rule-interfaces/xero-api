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
    public struct PaymentServices: PaymentServices.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Xero.Accounting.Failure) -> Xero.Accounting.PaymentServices
            func create(
                _ headers: XeroAccountingContracts2.PaymentServices.Request.CreateHeaders,
                _ request: XeroAccountingContracts2.PaymentServices.Request.Create
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.PaymentServices
        }
    }
}

extension XeroAccountingContracts2.PaymentServices: HTTP.Interface {}

extension XeroAccountingContracts2.PaymentServices.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/PaymentServices"
    }
}

extension XeroAccountingContracts2.PaymentServices.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api.xro/2.0/PaymentServices"
        HTTP.Header.record(XeroAccountingContracts2.PaymentServices.Request.CreateHeaders.self)
        HTTP.Body.json(XeroAccountingContracts2.PaymentServices.Request.Create.self)
    }
}

extension XeroAccountingContracts2.PaymentServices {
    public enum Request {}
}

extension XeroAccountingContracts2.PaymentServices.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts2.PaymentServices.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("PaymentServices")
        public var paymentServices: [Xero.Accounting.PaymentService]?

        public init(paymentServices: [Xero.Accounting.PaymentService]? = nil) {
            self.paymentServices = paymentServices
        }
    }
}

extension XeroAccountingContracts2.PaymentServices.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts2.PaymentServices.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
