public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BudgetLine: Hashable, Sendable, JSON.Coded {
        @Named("AccountID")
        public var accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("AccountCode")
        public var accountCode: String?
        @Named("BudgetBalances")
        public var budgetBalances: [Xero.Accounting.BudgetBalance]?

        public init(accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, accountCode: String? = nil, budgetBalances: [Xero.Accounting.BudgetBalance]? = nil) {
            self.accountId = accountId
            self.accountCode = accountCode
            self.budgetBalances = budgetBalances
        }
    }
}
