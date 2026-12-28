public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.AU {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReimbursementType: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String?
        @Named("AccountCode")
        public var accountCode: String?
        @Named("ReimbursementTypeID")
        public var reimbursementTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("UpdatedDateUTC")
        public var updatedDateUtc: String?
        @Named("CurrentRecord")
        public var currentRecord: Bool?

        public init(name: String? = nil, accountCode: String? = nil, reimbursementTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, updatedDateUtc: String? = nil, currentRecord: Bool? = nil) {
            self.name = name
            self.accountCode = accountCode
            self.reimbursementTypeId = reimbursementTypeId
            self.updatedDateUtc = updatedDateUtc
            self.currentRecord = currentRecord
        }
    }
}
