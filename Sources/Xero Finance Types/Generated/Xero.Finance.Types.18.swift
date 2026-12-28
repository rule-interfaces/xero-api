public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Finance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContactDetail: Hashable, Sendable, JSON.Coded {
        @Named("contactId")
        public var contactId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var name: String?
        public var total: Double?
        @Named("totalDetail")
        public var totalDetail: Xero.Finance.ContactTotalDetail?
        @Named("totalOther")
        public var totalOther: Xero.Finance.ContactTotalOther?
        @Named("accountCodes")
        public var accountCodes: [String]?

        public init(
            contactId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            name: String? = nil,
            total: Double? = nil,
            totalDetail: Xero.Finance.ContactTotalDetail? = nil,
            totalOther: Xero.Finance.ContactTotalOther? = nil,
            accountCodes: [String]? = nil
        ) {
            self.contactId = contactId
            self.name = name
            self.total = total
            self.totalDetail = totalDetail
            self.totalOther = totalOther
            self.accountCodes = accountCodes
        }
    }
}
