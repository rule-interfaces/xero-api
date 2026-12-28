public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Account.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LineSource: Hashable, Sendable, JSON.Coded {
        @Named("documentId")
        public var documentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("documentType")
        public var documentType: String?
        @Named("eventType")
        public var eventType: String?
        @Named("contactId")
        public var contactId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("contactName")
        public var contactName: String?
        public var reference: String?

        public init(
            documentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            documentType: String? = nil,
            eventType: String? = nil,
            contactId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            contactName: String? = nil,
            reference: String? = nil
        ) {
            self.documentId = documentId
            self.documentType = documentType
            self.eventType = eventType
            self.contactId = contactId
            self.contactName = contactName
            self.reference = reference
        }
    }
}
