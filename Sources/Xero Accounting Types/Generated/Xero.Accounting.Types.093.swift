import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BalanceDetails: Hashable, Sendable, JSON.Coded {
        @Named("Balance")
        public var balance: Double?
        @Named("CurrencyCode")
        public var currencyCode: String?
        @Named("CurrencyRate")
        public var currencyRate: Double?

        public init(balance: Double? = nil, currencyCode: String? = nil, currencyRate: Double? = nil) {
            self.balance = balance
            self.currencyCode = currencyCode
            self.currencyRate = currencyRate
        }
    }
}
