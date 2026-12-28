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

extension XeroAccountingContracts1.BrandingThemes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PaymentServices: PaymentServices.Interface, Sendable {
        public protocol Interface {
            func list(brandingThemeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Accounting.Failure) -> Xero.Accounting.PaymentServices
            func create(
                brandingThemeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroAccountingContracts1.BrandingThemes.PaymentServices.Request.CreateHeaders,
                _ request: XeroAccountingContracts1.BrandingThemes.PaymentServices.Request.Create
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.PaymentServices
        }
    }
}

extension XeroAccountingContracts1.BrandingThemes.PaymentServices: HTTP.Interface {}

extension XeroAccountingContracts1.BrandingThemes.PaymentServices.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/BrandingThemes"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "PaymentServices"
    }
}

extension XeroAccountingContracts1.BrandingThemes.PaymentServices.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api.xro/2.0/BrandingThemes"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "PaymentServices"
        HTTP.Header.record(XeroAccountingContracts1.BrandingThemes.PaymentServices.Request.CreateHeaders.self)
        HTTP.Body.json(XeroAccountingContracts1.BrandingThemes.PaymentServices.Request.Create.self)
    }
}

extension XeroAccountingContracts1.BrandingThemes.PaymentServices {
    public enum Request {}
}

extension XeroAccountingContracts1.BrandingThemes.PaymentServices.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts1.BrandingThemes.PaymentServices.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("PaymentServices")
        public var paymentServices: [Xero.Accounting.PaymentService]?

        public init(paymentServices: [Xero.Accounting.PaymentService]? = nil) {
            self.paymentServices = paymentServices
        }
    }
}

extension XeroAccountingContracts1.BrandingThemes.PaymentServices.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts1.BrandingThemes.PaymentServices.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
