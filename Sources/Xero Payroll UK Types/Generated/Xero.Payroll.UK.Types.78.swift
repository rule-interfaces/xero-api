public import JSON
public import JSON_Macros

extension Xero.Payroll.UK {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Accounts: Hashable, Sendable, JSON.Coded {
        public var accounts: [Xero.Payroll.UK.Account]?

        public init(accounts: [Xero.Payroll.UK.Account]? = nil) {
            self.accounts = accounts
        }
    }
}
