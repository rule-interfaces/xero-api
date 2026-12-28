import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Finance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BalanceSheetAccountGroup: Hashable, Sendable, JSON.Coded {
        @Named("accountTypes")
        public var accountTypes: [Xero.Finance.BalanceSheetAccountType]?
        public var total: Double?

        public init(accountTypes: [Xero.Finance.BalanceSheetAccountType]? = nil, total: Double? = nil) {
            self.accountTypes = accountTypes
            self.total = total
        }
    }
}
