public import JSON
public import JSON_Macros

extension Xero.Account.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LedgerDecimal: Hashable, Sendable, JSON.Coded {
        public var value: Double
        public var type: Xero.Account.Data.LedgerDecimal.TypeValue

        public init(value: Double, type: Xero.Account.Data.LedgerDecimal.TypeValue) {
            self.value = value
            self.type = type
        }
    }
}

extension Xero.Account.Data.LedgerDecimal.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DEBIT": .debit
            case "CREDIT": .credit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .debit: "DEBIT"
        case .credit: "CREDIT"
        case .other(let value): value
        }
    }
}

extension Xero.Account.Data.LedgerDecimal {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case debit
        case credit
        case other(String)
    }
}
