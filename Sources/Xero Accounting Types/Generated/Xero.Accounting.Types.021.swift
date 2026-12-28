public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Allocation: Hashable, Sendable, JSON.Coded {
        @Named("Invoice")
        public var invoice: Xero.Accounting.Invoice
        @Named("Amount")
        public var amount: Double
        @Named("Date")
        public var date: String
        @Named("AllocationID")
        public var allocationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("Overpayment")
        public var overpayment: Xero.Accounting.Overpayment?
        @Named("Prepayment")
        public var prepayment: Xero.Accounting.Prepayment?
        @Named("CreditNote")
        public var creditNote: Xero.Accounting.CreditNote?
        @Named("IsDeleted")
        public var isDeleted: Bool?
        @Named("StatusAttributeString")
        public var statusAttributeString: String?
        @Named("ValidationErrors")
        public var validationErrors: [Xero.Accounting.ValidationError]?

        @inline(never)
        public init(
            invoice: Xero.Accounting.Invoice,
            amount: Double,
            date: String,
            allocationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            overpayment: Xero.Accounting.Overpayment? = nil,
            prepayment: Xero.Accounting.Prepayment? = nil,
            creditNote: Xero.Accounting.CreditNote? = nil,
            isDeleted: Bool? = nil,
            statusAttributeString: String? = nil,
            validationErrors: [Xero.Accounting.ValidationError]? = nil
        ) {
            self.invoice = invoice
            self.amount = amount
            self.date = date
            self.allocationId = allocationId
            self.overpayment = overpayment
            self.prepayment = prepayment
            self.creditNote = creditNote
            self.isDeleted = isDeleted
            self.statusAttributeString = statusAttributeString
            self.validationErrors = validationErrors
        }
    }
}
