import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Bank.Feeds {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StartBalance: Hashable, Sendable, JSON.Coded {
        public var amount: Double?
        @Named("creditDebitIndicator")
        public var creditDebitIndicator: Xero.Bank.Feeds.StartBalance.CreditDebitIndicator?

        public init(amount: Double? = nil, creditDebitIndicator: Xero.Bank.Feeds.StartBalance.CreditDebitIndicator? = nil) {
            self.amount = amount
            self.creditDebitIndicator = creditDebitIndicator
        }
    }
}

extension Xero.Bank.Feeds.StartBalance.CreditDebitIndicator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CREDIT": .credit
            case "DEBIT": .debit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .credit: "CREDIT"
        case .debit: "DEBIT"
        case .other(let value): value
        }
    }
}

extension Xero.Bank.Feeds.StartBalance {
    public enum CreditDebitIndicator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case credit
        case debit
        case other(String)
    }
}
