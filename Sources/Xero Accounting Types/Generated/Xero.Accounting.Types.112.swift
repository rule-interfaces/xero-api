import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BudgetBalance: Hashable, Sendable, JSON.Coded {
        @Named("Period")
        public var period: String?
        @Named("Amount")
        public var amount: Double?

        public init(period: String? = nil, amount: Double? = nil) {
            self.period = period
            self.amount = amount
        }
    }
}
