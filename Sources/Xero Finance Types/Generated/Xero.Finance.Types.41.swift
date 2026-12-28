public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Finance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContactResponse: Hashable, Sendable, JSON.Coded {
        @Named("contactId")
        public var contactId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("contactName")
        public var contactName: String?

        public init(contactId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, contactName: String? = nil) {
            self.contactId = contactId
            self.contactName = contactName
        }
    }
}
