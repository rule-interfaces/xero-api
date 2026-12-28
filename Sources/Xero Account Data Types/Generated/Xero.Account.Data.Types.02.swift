import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Account.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountMovementsResponse: Hashable, Sendable, JSON.Coded {
        @Named("accountMovements")
        public var accountMovements: [Xero.Account.Data.AccountMovement]

        public init(accountMovements: [Xero.Account.Data.AccountMovement]) {
            self.accountMovements = accountMovements
        }
    }
}
