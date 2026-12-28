public import JSON
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Accounts: Hashable, Sendable, JSON.Coded {
        public var accounts: [Xero.Payroll.NZ.Account]?

        public init(accounts: [Xero.Payroll.NZ.Account]? = nil) {
            self.accounts = accounts
        }
    }
}
