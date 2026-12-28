import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Account.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountBalancesResponse: Hashable, Sendable, JSON.Coded {
        @Named("accountBalances")
        public var accountBalances: [Xero.Account.Data.AccountBalance]

        public init(accountBalances: [Xero.Account.Data.AccountBalance]) {
            self.accountBalances = accountBalances
        }
    }
}
