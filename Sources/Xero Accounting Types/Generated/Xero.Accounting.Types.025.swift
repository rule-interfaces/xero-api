import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Currencies: Hashable, Sendable, JSON.Coded {
        @Named("Currencies")
        public var currencies: [Xero.Accounting.Currency]?

        public init(currencies: [Xero.Accounting.Currency]? = nil) {
            self.currencies = currencies
        }
    }
}

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExpenseClaims: Hashable, Sendable, JSON.Coded {
        @Named("ExpenseClaims")
        public var expenseClaims: [Xero.Accounting.ExpenseClaim]?

        public init(expenseClaims: [Xero.Accounting.ExpenseClaim]? = nil) {
            self.expenseClaims = expenseClaims
        }
    }
}
