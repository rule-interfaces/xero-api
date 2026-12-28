public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.UK {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReimbursementLine: Hashable, Sendable, JSON.Coded {
        @Named("reimbursementTypeID")
        public var reimbursementTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var description: String?
        public var amount: Double?

        public init(reimbursementTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, description: String? = nil, amount: Double? = nil) {
            self.reimbursementTypeId = reimbursementTypeId
            self.description = description
            self.amount = amount
        }
    }
}
