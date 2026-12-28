public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Finance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreditNoteResponse: Hashable, Sendable, JSON.Coded {
        @Named("creditNoteId")
        public var creditNoteId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var contact: Xero.Finance.ContactResponse?
        public var total: Double?
        @Named("lineItems")
        public var lineItems: [Xero.Finance.LineItemResponse]?

        public init(
            creditNoteId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            contact: Xero.Finance.ContactResponse? = nil,
            total: Double? = nil,
            lineItems: [Xero.Finance.LineItemResponse]? = nil
        ) {
            self.creditNoteId = creditNoteId
            self.contact = contact
            self.total = total
            self.lineItems = lineItems
        }
    }
}
