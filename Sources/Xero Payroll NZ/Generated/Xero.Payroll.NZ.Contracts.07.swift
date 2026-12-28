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
public import Xero_Payroll_NZ_Types

extension XeroPayrollNZContracts.API.Employees {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PaymentMethods: PaymentMethods.Interface, Sendable {
        public protocol Interface {
            func get(employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.PaymentMethodObject
            func create(
                employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroPayrollNZContracts.API.Employees.PaymentMethods.Request.CreateHeaders,
                _ request: XeroPayrollNZContracts.API.Employees.PaymentMethods.Request.Create
            ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.PaymentMethodObject
        }
    }
}

extension XeroPayrollNZContracts.API.Employees.PaymentMethods: HTTP.Interface {}

extension XeroPayrollNZContracts.API.Employees.PaymentMethods.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/Employees"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "PaymentMethods"
    }
}

extension XeroPayrollNZContracts.API.Employees.PaymentMethods.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "payroll.xro/2.0/Employees"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "PaymentMethods"
        HTTP.Header.record(XeroPayrollNZContracts.API.Employees.PaymentMethods.Request.CreateHeaders.self)
        HTTP.Body.json(XeroPayrollNZContracts.API.Employees.PaymentMethods.Request.Create.self)
    }
}

extension XeroPayrollNZContracts.API.Employees.PaymentMethods {
    public enum Request {}
}

extension XeroPayrollNZContracts.API.Employees.PaymentMethods.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollNZContracts.API.Employees.PaymentMethods.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("paymentMethod")
        public var paymentMethod: XeroPayrollNZContracts.API.Employees.PaymentMethods.Request.Create.PaymentMethod?
        @Named("bankAccounts")
        public var bankAccounts: [Xero.Payroll.NZ.BankAccount]?

        public init(paymentMethod: XeroPayrollNZContracts.API.Employees.PaymentMethods.Request.Create.PaymentMethod? = nil, bankAccounts: [Xero.Payroll.NZ.BankAccount]? = nil) {
            self.paymentMethod = paymentMethod
            self.bankAccounts = bankAccounts
        }
    }
}

extension XeroPayrollNZContracts.API.Employees.PaymentMethods.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroPayrollNZContracts.API.Employees.PaymentMethods.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollNZContracts.API.Employees.PaymentMethods.Request.Create.PaymentMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Cheque": .cheque
            case "Electronically": .electronically
            case "Manual": .manual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cheque: "Cheque"
        case .electronically: "Electronically"
        case .manual: "Manual"
        case .other(let value): value
        }
    }
}

extension XeroPayrollNZContracts.API.Employees.PaymentMethods.Request.Create {
    public enum PaymentMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cheque
        case electronically
        case manual
        case other(String)
    }
}
