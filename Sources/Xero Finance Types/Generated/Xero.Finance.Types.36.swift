public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Finance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankTransactionResponse: Hashable, Sendable, JSON.Coded {
        @Named("bankTransactionId")
        public var bankTransactionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("batchPaymentId")
        public var batchPaymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var contact: Xero.Finance.ContactResponse?
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var amount: Double?
        @Named("lineItems")
        public var lineItems: [Xero.Finance.LineItemResponse]?

        public init(
            bankTransactionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            batchPaymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            contact: Xero.Finance.ContactResponse? = nil,
            date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            amount: Double? = nil,
            lineItems: [Xero.Finance.LineItemResponse]? = nil
        ) {
            self.bankTransactionId = bankTransactionId
            self.batchPaymentId = batchPaymentId
            self.contact = contact
            self.date = date
            self.amount = amount
            self.lineItems = lineItems
        }
    }
}
