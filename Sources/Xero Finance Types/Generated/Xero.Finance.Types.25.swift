public import JSON
public import JSON_Macros

extension Xero.Finance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PnlAccountType: Hashable, Sendable, JSON.Coded {
        public var total: Double?
        public var title: String?
        public var accounts: [Xero.Finance.PnlAccount]?

        public init(total: Double? = nil, title: String? = nil, accounts: [Xero.Finance.PnlAccount]? = nil) {
            self.total = total
            self.title = title
            self.accounts = accounts
        }
    }
}
