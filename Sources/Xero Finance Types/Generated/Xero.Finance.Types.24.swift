public import JSON
public import JSON_Macros

extension Xero.Finance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CashflowType: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var total: Double?
        public var accounts: [Xero.Finance.CashflowAccount]?

        public init(name: String? = nil, total: Double? = nil, accounts: [Xero.Finance.CashflowAccount]? = nil) {
            self.name = name
            self.total = total
            self.accounts = accounts
        }
    }
}
