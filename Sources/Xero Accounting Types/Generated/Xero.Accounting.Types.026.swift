public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExpenseClaim: Hashable, Sendable, JSON.Coded {
        @Named("ExpenseClaimID")
        public var expenseClaimId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("Status")
        public var status: Xero.Accounting.ExpenseClaim.Status?
        @Named("Payments")
        public var payments: [Xero.Accounting.Payment]?
        @Named("User")
        public var user: Xero.Accounting.User?
        @Named("Receipts")
        public var receipts: [Xero.Accounting.Receipt]?
        @Named("UpdatedDateUTC")
        public var updatedDateUtc: String?
        @Named("Total")
        public var total: Double?
        @Named("AmountDue")
        public var amountDue: Double?
        @Named("AmountPaid")
        public var amountPaid: Double?
        @Named("PaymentDueDate")
        public var paymentDueDate: String?
        @Named("ReportingDate")
        public var reportingDate: String?
        @Named("ReceiptID")
        public var receiptId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            expenseClaimId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            status: Xero.Accounting.ExpenseClaim.Status? = nil,
            payments: [Xero.Accounting.Payment]? = nil,
            user: Xero.Accounting.User? = nil,
            receipts: [Xero.Accounting.Receipt]? = nil,
            updatedDateUtc: String? = nil,
            total: Double? = nil,
            amountDue: Double? = nil,
            amountPaid: Double? = nil,
            paymentDueDate: String? = nil,
            reportingDate: String? = nil,
            receiptId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.expenseClaimId = expenseClaimId
            self.status = status
            self.payments = payments
            self.user = user
            self.receipts = receipts
            self.updatedDateUtc = updatedDateUtc
            self.total = total
            self.amountDue = amountDue
            self.amountPaid = amountPaid
            self.paymentDueDate = paymentDueDate
            self.reportingDate = reportingDate
            self.receiptId = receiptId
        }
    }
}

extension Xero.Accounting.ExpenseClaim.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SUBMITTED": .submitted
            case "AUTHORISED": .authorised
            case "PAID": .paid
            case "VOIDED": .voided
            case "DELETED": .deleted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .submitted: "SUBMITTED"
        case .authorised: "AUTHORISED"
        case .paid: "PAID"
        case .voided: "VOIDED"
        case .deleted: "DELETED"
        case .other(let value): value
        }
    }
}

extension Xero.Accounting.ExpenseClaim {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case submitted
        case authorised
        case paid
        case voided
        case deleted
        case other(String)
    }
}
