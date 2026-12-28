import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.UK {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethod: Hashable, Sendable, JSON.Coded {
        @Named("paymentMethod")
        public var paymentMethod: Xero.Payroll.UK.PaymentMethod.PaymentMethodValue
        @Named("bankAccounts")
        public var bankAccounts: [Xero.Payroll.UK.BankAccount]?

        public init(paymentMethod: Xero.Payroll.UK.PaymentMethod.PaymentMethodValue, bankAccounts: [Xero.Payroll.UK.BankAccount]? = nil) {
            self.paymentMethod = paymentMethod
            self.bankAccounts = bankAccounts
        }
    }
}

extension Xero.Payroll.UK.PaymentMethod.PaymentMethodValue {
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

extension Xero.Payroll.UK.PaymentMethod {
    public enum PaymentMethodValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cheque
        case electronically
        case manual
        case other(String)
    }
}
