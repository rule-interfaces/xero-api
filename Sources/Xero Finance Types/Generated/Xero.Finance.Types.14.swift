import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Finance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PnlAccountClass: Hashable, Sendable, JSON.Coded {
        public var total: Double?
        @Named("accountTypes")
        public var accountTypes: [Xero.Finance.PnlAccountType]?

        public init(total: Double? = nil, accountTypes: [Xero.Finance.PnlAccountType]? = nil) {
            self.total = total
            self.accountTypes = accountTypes
        }
    }
}
