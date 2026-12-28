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
    public struct PaymentResponse: Hashable, Sendable, JSON.Coded {
        @Named("paymentId")
        public var paymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("batchPaymentId")
        public var batchPaymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var amount: Double?
        @Named("bankAmount")
        public var bankAmount: Double?
        @Named("currencyRate")
        public var currencyRate: Double?
        public var invoice: Xero.Finance.InvoiceResponse?
        @Named("creditNote")
        public var creditNote: Xero.Finance.CreditNoteResponse?
        public var prepayment: Xero.Finance.PrepaymentResponse?
        public var overpayment: Xero.Finance.OverpaymentResponse?

        public init(
            paymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            batchPaymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            amount: Double? = nil,
            bankAmount: Double? = nil,
            currencyRate: Double? = nil,
            invoice: Xero.Finance.InvoiceResponse? = nil,
            creditNote: Xero.Finance.CreditNoteResponse? = nil,
            prepayment: Xero.Finance.PrepaymentResponse? = nil,
            overpayment: Xero.Finance.OverpaymentResponse? = nil
        ) {
            self.paymentId = paymentId
            self.batchPaymentId = batchPaymentId
            self.date = date
            self.amount = amount
            self.bankAmount = bankAmount
            self.currencyRate = currencyRate
            self.invoice = invoice
            self.creditNote = creditNote
            self.prepayment = prepayment
            self.overpayment = overpayment
        }
    }
}
