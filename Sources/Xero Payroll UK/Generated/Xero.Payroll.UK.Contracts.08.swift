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
public import Xero_Payroll_UK_Types

extension XeroPayrollUKContracts.API.Employees {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PaymentMethods: PaymentMethods.Interface, Sendable {
        public protocol Interface {
            func get(employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.PaymentMethodObject
            func create(
                employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroPayrollUKContracts.API.Employees.PaymentMethods.Request.CreateHeaders,
                _ request: XeroPayrollUKContracts.API.Employees.PaymentMethods.Request.Create
            ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.PaymentMethodObject
        }
    }
}

extension XeroPayrollUKContracts.API.Employees.PaymentMethods: HTTP.Interface {}

extension XeroPayrollUKContracts.API.Employees.PaymentMethods.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/Employees"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "PaymentMethods"
    }
}

extension XeroPayrollUKContracts.API.Employees.PaymentMethods.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "payroll.xro/2.0/Employees"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "PaymentMethods"
        HTTP.Header.record(XeroPayrollUKContracts.API.Employees.PaymentMethods.Request.CreateHeaders.self)
        HTTP.Body.json(XeroPayrollUKContracts.API.Employees.PaymentMethods.Request.Create.self)
    }
}

extension XeroPayrollUKContracts.API.Employees.PaymentMethods {
    public enum Request {}
}

extension XeroPayrollUKContracts.API.Employees.PaymentMethods.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollUKContracts.API.Employees.PaymentMethods.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("paymentMethod")
        public var paymentMethod: XeroPayrollUKContracts.API.Employees.PaymentMethods.Request.Create.PaymentMethod
        @Named("bankAccounts")
        public var bankAccounts: [Xero.Payroll.UK.BankAccount]?

        public init(paymentMethod: XeroPayrollUKContracts.API.Employees.PaymentMethods.Request.Create.PaymentMethod, bankAccounts: [Xero.Payroll.UK.BankAccount]? = nil) {
            self.paymentMethod = paymentMethod
            self.bankAccounts = bankAccounts
        }
    }
}

extension XeroPayrollUKContracts.API.Employees.PaymentMethods.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroPayrollUKContracts.API.Employees.PaymentMethods.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollUKContracts.API.Employees.PaymentMethods.Request.Create.PaymentMethod {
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

extension XeroPayrollUKContracts.API.Employees.PaymentMethods.Request.Create {
    public enum PaymentMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cheque
        case electronically
        case manual
        case other(String)
    }
}
