import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Finance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CashAccountResponse: Hashable, Sendable, JSON.Coded {
        @Named("unreconciledAmountPos")
        public var unreconciledAmountPos: Double?
        @Named("unreconciledAmountNeg")
        public var unreconciledAmountNeg: Double?
        @Named("startingBalance")
        public var startingBalance: Double?
        @Named("accountBalance")
        public var accountBalance: Double?
        @Named("balanceCurrency")
        public var balanceCurrency: String?

        public init(unreconciledAmountPos: Double? = nil, unreconciledAmountNeg: Double? = nil, startingBalance: Double? = nil, accountBalance: Double? = nil, balanceCurrency: String? = nil) {
            self.unreconciledAmountPos = unreconciledAmountPos
            self.unreconciledAmountNeg = unreconciledAmountNeg
            self.startingBalance = startingBalance
            self.accountBalance = accountBalance
            self.balanceCurrency = balanceCurrency
        }
    }
}
