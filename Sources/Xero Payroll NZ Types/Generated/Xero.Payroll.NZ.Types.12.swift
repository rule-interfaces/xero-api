import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankAccount: Hashable, Sendable, JSON.Coded {
        @Named("accountName")
        public var accountName: String
        @Named("accountNumber")
        public var accountNumber: String
        @Named("sortCode")
        public var sortCode: String
        public var particulars: String?
        public var code: String?
        @Named("dollarAmount")
        public var dollarAmount: Double?
        public var reference: String?
        @Named("calculationType")
        public var calculationType: Xero.Payroll.NZ.BankAccount.CalculationType?

        public init(
            accountName: String,
            accountNumber: String,
            sortCode: String,
            particulars: String? = nil,
            code: String? = nil,
            dollarAmount: Double? = nil,
            reference: String? = nil,
            calculationType: Xero.Payroll.NZ.BankAccount.CalculationType? = nil
        ) {
            self.accountName = accountName
            self.accountNumber = accountNumber
            self.sortCode = sortCode
            self.particulars = particulars
            self.code = code
            self.dollarAmount = dollarAmount
            self.reference = reference
            self.calculationType = calculationType
        }
    }
}

extension Xero.Payroll.NZ.BankAccount.CalculationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FixedAmount": .fixedAmount
            case "Balance": .balance
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fixedAmount: "FixedAmount"
        case .balance: "Balance"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.NZ.BankAccount {
    public enum CalculationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedAmount
        case balance
        case other(String)
    }
}
