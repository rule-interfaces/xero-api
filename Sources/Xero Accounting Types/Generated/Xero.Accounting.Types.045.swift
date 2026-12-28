public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payment: Hashable, Sendable, JSON.Coded {
        @Named("Invoice")
        public var invoice: Xero.Accounting.Invoice?
        @Named("CreditNote")
        public var creditNote: Xero.Accounting.CreditNote?
        @Named("Prepayment")
        public var prepayment: Xero.Accounting.Prepayment?
        @Named("Overpayment")
        public var overpayment: Xero.Accounting.Overpayment?
        @Named("InvoiceNumber")
        public var invoiceNumber: String?
        @Named("CreditNoteNumber")
        public var creditNoteNumber: String?
        @Named("BatchPayment")
        public var batchPayment: Xero.Accounting.BatchPayment?
        @Named("Account")
        public var account: Xero.Accounting.Account?
        @Named("Code")
        public var code: String?
        @Named("Date")
        public var date: String?
        @Named("CurrencyRate")
        public var currencyRate: Double?
        @Named("Amount")
        public var amount: Double?
        @Named("BankAmount")
        public var bankAmount: Double?
        @Named("Reference")
        public var reference: String?
        @Named("IsReconciled")
        public var isReconciled: Bool?
        @Named("Status")
        public var status: Xero.Accounting.Payment.Status?
        @Named("PaymentType")
        public var paymentType: Xero.Accounting.Payment.PaymentType?
        @Named("UpdatedDateUTC")
        public var updatedDateUtc: String?
        @Named("UpdatedDateUTCString")
        public var updatedDateUtcString: String?
        @Named("PaymentID")
        public var paymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("BatchPaymentID")
        public var batchPaymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("BankAccountNumber")
        public var bankAccountNumber: String?
        @Named("Particulars")
        public var particulars: String?
        @Named("Details")
        public var details: String?
        @Named("HasAccount")
        public var hasAccount: Bool?
        @Named("HasValidationErrors")
        public var hasValidationErrors: Bool?
        @Named("StatusAttributeString")
        public var statusAttributeString: String?
        @Named("ValidationErrors")
        public var validationErrors: [Xero.Accounting.ValidationError]?
        @Named("Warnings")
        public var warnings: [Xero.Accounting.ValidationError]?

        @inline(never)
        public init(
            invoice: Xero.Accounting.Invoice? = nil,
            creditNote: Xero.Accounting.CreditNote? = nil,
            prepayment: Xero.Accounting.Prepayment? = nil,
            overpayment: Xero.Accounting.Overpayment? = nil,
            invoiceNumber: String? = nil,
            creditNoteNumber: String? = nil,
            batchPayment: Xero.Accounting.BatchPayment? = nil,
            account: Xero.Accounting.Account? = nil,
            code: String? = nil,
            date: String? = nil,
            currencyRate: Double? = nil,
            amount: Double? = nil,
            bankAmount: Double? = nil,
            reference: String? = nil,
            isReconciled: Bool? = nil,
            status: Xero.Accounting.Payment.Status? = nil,
            paymentType: Xero.Accounting.Payment.PaymentType? = nil,
            updatedDateUtc: String? = nil,
            updatedDateUtcString: String? = nil,
            paymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            batchPaymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            bankAccountNumber: String? = nil,
            particulars: String? = nil,
            details: String? = nil,
            hasAccount: Bool? = nil,
            hasValidationErrors: Bool? = nil,
            statusAttributeString: String? = nil,
            validationErrors: [Xero.Accounting.ValidationError]? = nil,
            warnings: [Xero.Accounting.ValidationError]? = nil
        ) {
            self.invoice = invoice
            self.creditNote = creditNote
            self.prepayment = prepayment
            self.overpayment = overpayment
            self.invoiceNumber = invoiceNumber
            self.creditNoteNumber = creditNoteNumber
            self.batchPayment = batchPayment
            self.account = account
            self.code = code
            self.date = date
            self.currencyRate = currencyRate
            self.amount = amount
            self.bankAmount = bankAmount
            self.reference = reference
            self.isReconciled = isReconciled
            self.status = status
            self.paymentType = paymentType
            self.updatedDateUtc = updatedDateUtc
            self.updatedDateUtcString = updatedDateUtcString
            self.paymentId = paymentId
            self.batchPaymentId = batchPaymentId
            self.bankAccountNumber = bankAccountNumber
            self.particulars = particulars
            self.details = details
            self.hasAccount = hasAccount
            self.hasValidationErrors = hasValidationErrors
            self.statusAttributeString = statusAttributeString
            self.validationErrors = validationErrors
            self.warnings = warnings
        }
    }
}

extension Xero.Accounting.Payment.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTHORISED": .authorised
            case "DELETED": .deleted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authorised: "AUTHORISED"
        case .deleted: "DELETED"
        case .other(let value): value
        }
    }
}

extension Xero.Accounting.Payment.PaymentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACCRECPAYMENT": .accrecpayment
            case "ACCPAYPAYMENT": .accpaypayment
            case "ARCREDITPAYMENT": .arcreditpayment
            case "APCREDITPAYMENT": .apcreditpayment
            case "AROVERPAYMENTPAYMENT": .aroverpaymentpayment
            case "ARPREPAYMENTPAYMENT": .arprepaymentpayment
            case "APPREPAYMENTPAYMENT": .apprepaymentpayment
            case "APOVERPAYMENTPAYMENT": .apoverpaymentpayment
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accrecpayment: "ACCRECPAYMENT"
        case .accpaypayment: "ACCPAYPAYMENT"
        case .arcreditpayment: "ARCREDITPAYMENT"
        case .apcreditpayment: "APCREDITPAYMENT"
        case .aroverpaymentpayment: "AROVERPAYMENTPAYMENT"
        case .arprepaymentpayment: "ARPREPAYMENTPAYMENT"
        case .apprepaymentpayment: "APPREPAYMENTPAYMENT"
        case .apoverpaymentpayment: "APOVERPAYMENTPAYMENT"
        case .other(let value): value
        }
    }
}

extension Xero.Accounting.Payment {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authorised
        case deleted
        case other(String)
    }
}

extension Xero.Accounting.Payment {
    public enum PaymentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accrecpayment
        case accpaypayment
        case arcreditpayment
        case apcreditpayment
        case aroverpaymentpayment
        case arprepaymentpayment
        case apprepaymentpayment
        case apoverpaymentpayment
        case other(String)
    }
}
