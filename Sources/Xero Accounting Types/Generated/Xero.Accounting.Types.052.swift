public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Receipt: Hashable, Sendable, JSON.Coded {
        @Named("Date")
        public var date: String?
        @Named("Contact")
        public var contact: Xero.Accounting.Contact?
        @Named("LineItems")
        public var lineItems: [Xero.Accounting.LineItem]?
        @Named("User")
        public var user: Xero.Accounting.User?
        @Named("Reference")
        public var reference: String?
        @Named("LineAmountTypes")
        public var lineAmountTypes: Xero.Accounting.Receipt.LineAmountTypes?
        @Named("SubTotal")
        public var subTotal: Double?
        @Named("TotalTax")
        public var totalTax: Double?
        @Named("Total")
        public var total: Double?
        @Named("ReceiptID")
        public var receiptId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("Status")
        public var status: Xero.Accounting.Receipt.Status?
        @Named("ReceiptNumber")
        public var receiptNumber: String?
        @Named("UpdatedDateUTC")
        public var updatedDateUtc: String?
        @Named("HasAttachments")
        public var hasAttachments: Bool?
        @Named("Url")
        public var url: String?
        @Named("ValidationErrors")
        public var validationErrors: [Xero.Accounting.ValidationError]?
        @Named("Warnings")
        public var warnings: [Xero.Accounting.ValidationError]?
        @Named("Attachments")
        public var attachments: [Xero.Accounting.Attachment]?

        @inline(never)
        public init(
            date: String? = nil,
            contact: Xero.Accounting.Contact? = nil,
            lineItems: [Xero.Accounting.LineItem]? = nil,
            user: Xero.Accounting.User? = nil,
            reference: String? = nil,
            lineAmountTypes: Xero.Accounting.Receipt.LineAmountTypes? = nil,
            subTotal: Double? = nil,
            totalTax: Double? = nil,
            total: Double? = nil,
            receiptId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            status: Xero.Accounting.Receipt.Status? = nil,
            receiptNumber: String? = nil,
            updatedDateUtc: String? = nil,
            hasAttachments: Bool? = nil,
            url: String? = nil,
            validationErrors: [Xero.Accounting.ValidationError]? = nil,
            warnings: [Xero.Accounting.ValidationError]? = nil,
            attachments: [Xero.Accounting.Attachment]? = nil
        ) {
            self.date = date
            self.contact = contact
            self.lineItems = lineItems
            self.user = user
            self.reference = reference
            self.lineAmountTypes = lineAmountTypes
            self.subTotal = subTotal
            self.totalTax = totalTax
            self.total = total
            self.receiptId = receiptId
            self.status = status
            self.receiptNumber = receiptNumber
            self.updatedDateUtc = updatedDateUtc
            self.hasAttachments = hasAttachments
            self.url = url
            self.validationErrors = validationErrors
            self.warnings = warnings
            self.attachments = attachments
        }
    }
}

extension Xero.Accounting.Receipt.LineAmountTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Exclusive": .exclusive
            case "Inclusive": .inclusive
            case "NoTax": .noTax
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .exclusive: "Exclusive"
        case .inclusive: "Inclusive"
        case .noTax: "NoTax"
        case .other(let value): value
        }
    }
}

extension Xero.Accounting.Receipt.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DRAFT": .draft
            case "SUBMITTED": .submitted
            case "AUTHORISED": .authorised
            case "DECLINED": .declined
            case "VOIDED": .voided
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "DRAFT"
        case .submitted: "SUBMITTED"
        case .authorised: "AUTHORISED"
        case .declined: "DECLINED"
        case .voided: "VOIDED"
        case .other(let value): value
        }
    }
}

extension Xero.Accounting.Receipt {
    public enum LineAmountTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exclusive
        case inclusive
        case noTax
        case other(String)
    }
}

extension Xero.Accounting.Receipt {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case submitted
        case authorised
        case declined
        case voided
        case other(String)
    }
}
