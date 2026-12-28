import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Balances: Hashable, Sendable, JSON.Coded {
        @Named("AccountsReceivable")
        public var accountsReceivable: Xero.Accounting.AccountsReceivable?
        @Named("AccountsPayable")
        public var accountsPayable: Xero.Accounting.AccountsPayable?

        public init(accountsReceivable: Xero.Accounting.AccountsReceivable? = nil, accountsPayable: Xero.Accounting.AccountsPayable? = nil) {
            self.accountsReceivable = accountsReceivable
            self.accountsPayable = accountsPayable
        }
    }
}
