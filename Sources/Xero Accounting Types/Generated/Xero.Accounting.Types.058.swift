import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversionBalances: Hashable, Sendable, JSON.Coded {
        @Named("AccountCode")
        public var accountCode: String?
        @Named("Balance")
        public var balance: Double?
        @Named("BalanceDetails")
        public var balanceDetails: [Xero.Accounting.BalanceDetails]?

        public init(accountCode: String? = nil, balance: Double? = nil, balanceDetails: [Xero.Accounting.BalanceDetails]? = nil) {
            self.accountCode = accountCode
            self.balance = balance
            self.balanceDetails = balanceDetails
        }
    }
}
