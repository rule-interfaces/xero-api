public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.UK {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reimbursement: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("accountID")
        public var accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("reimbursementID")
        public var reimbursementId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("currentRecord")
        public var currentRecord: Bool?

        public init(name: String, accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, reimbursementId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, currentRecord: Bool? = nil) {
            self.name = name
            self.accountId = accountId
            self.reimbursementId = reimbursementId
            self.currentRecord = currentRecord
        }
    }
}
