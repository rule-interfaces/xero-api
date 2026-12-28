import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Finance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BalanceSheetAccountType: Hashable, Sendable, JSON.Coded {
        @Named("accountType")
        public var accountType: String?
        public var accounts: [Xero.Finance.BalanceSheetAccountDetail]?
        public var total: Double?

        public init(accountType: String? = nil, accounts: [Xero.Finance.BalanceSheetAccountDetail]? = nil, total: Double? = nil) {
            self.accountType = accountType
            self.accounts = accounts
            self.total = total
        }
    }
}
