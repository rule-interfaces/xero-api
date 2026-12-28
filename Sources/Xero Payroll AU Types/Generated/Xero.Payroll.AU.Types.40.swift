public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.AU {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReimbursementLine: Hashable, Sendable, JSON.Coded {
        @Named("ReimbursementTypeID")
        public var reimbursementTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("Amount")
        public var amount: Double?
        @Named("Description")
        public var description: String?
        @Named("ExpenseAccount")
        public var expenseAccount: String?

        public init(reimbursementTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, amount: Double? = nil, description: String? = nil, expenseAccount: String? = nil) {
            self.reimbursementTypeId = reimbursementTypeId
            self.amount = amount
            self.description = description
            self.expenseAccount = expenseAccount
        }
    }
}
