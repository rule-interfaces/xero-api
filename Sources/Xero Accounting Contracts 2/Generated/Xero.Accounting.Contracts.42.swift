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
    public struct Setup: Setup.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: XeroAccountingContracts2.Setup.Request.CreateHeaders,
                _ request: XeroAccountingContracts2.Setup.Request.Create
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.ImportSummaryObject
        }
    }
}

extension XeroAccountingContracts2.Setup: HTTP.Interface {}

extension XeroAccountingContracts2.Setup.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api.xro/2.0/Setup"
        HTTP.Header.record(XeroAccountingContracts2.Setup.Request.CreateHeaders.self)
        HTTP.Body.json(XeroAccountingContracts2.Setup.Request.Create.self)
    }
}

extension XeroAccountingContracts2.Setup {
    public enum Request {}
}

extension XeroAccountingContracts2.Setup.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts2.Setup.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("ConversionDate")
        public var conversionDate: Xero.Accounting.ConversionDate?
        @Named("ConversionBalances")
        public var conversionBalances: [Xero.Accounting.ConversionBalances]?
        @Named("Accounts")
        public var accounts: [Xero.Accounting.Account]?

        public init(conversionDate: Xero.Accounting.ConversionDate? = nil, conversionBalances: [Xero.Accounting.ConversionBalances]? = nil, accounts: [Xero.Accounting.Account]? = nil) {
            self.conversionDate = conversionDate
            self.conversionBalances = conversionBalances
            self.accounts = accounts
        }
    }
}

extension XeroAccountingContracts2.Setup.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts2.Setup.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
