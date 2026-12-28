public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManualJournal: Hashable, Sendable, JSON.Coded {
        @Named("Narration")
        public var narration: String
        @Named("JournalLines")
        public var journalLines: [Xero.Accounting.ManualJournalLine]?
        @Named("Date")
        public var date: String?
        @Named("LineAmountTypes")
        public var lineAmountTypes: Xero.Accounting.ManualJournal.LineAmountTypes?
        @Named("Status")
        public var status: Xero.Accounting.ManualJournal.Status?
        @Named("Url")
        public var url: String?
        @Named("ShowOnCashBasisReports")
        public var showOnCashBasisReports: Bool?
        @Named("HasAttachments")
        public var hasAttachments: Bool?
        @Named("UpdatedDateUTC")
        public var updatedDateUtc: String?
        @Named("ManualJournalID")
        public var manualJournalId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("StatusAttributeString")
        public var statusAttributeString: String?
        @Named("Warnings")
        public var warnings: [Xero.Accounting.ValidationError]?
        @Named("ValidationErrors")
        public var validationErrors: [Xero.Accounting.ValidationError]?
        @Named("Attachments")
        public var attachments: [Xero.Accounting.Attachment]?

        public init(
            narration: String,
            journalLines: [Xero.Accounting.ManualJournalLine]? = nil,
            date: String? = nil,
            lineAmountTypes: Xero.Accounting.ManualJournal.LineAmountTypes? = nil,
            status: Xero.Accounting.ManualJournal.Status? = nil,
            url: String? = nil,
            showOnCashBasisReports: Bool? = nil,
            hasAttachments: Bool? = nil,
            updatedDateUtc: String? = nil,
            manualJournalId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            statusAttributeString: String? = nil,
            warnings: [Xero.Accounting.ValidationError]? = nil,
            validationErrors: [Xero.Accounting.ValidationError]? = nil,
            attachments: [Xero.Accounting.Attachment]? = nil
        ) {
            self.narration = narration
            self.journalLines = journalLines
            self.date = date
            self.lineAmountTypes = lineAmountTypes
            self.status = status
            self.url = url
            self.showOnCashBasisReports = showOnCashBasisReports
            self.hasAttachments = hasAttachments
            self.updatedDateUtc = updatedDateUtc
            self.manualJournalId = manualJournalId
            self.statusAttributeString = statusAttributeString
            self.warnings = warnings
            self.validationErrors = validationErrors
            self.attachments = attachments
        }
    }
}

extension Xero.Accounting.ManualJournal.LineAmountTypes {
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

extension Xero.Accounting.ManualJournal.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DRAFT": .draft
            case "POSTED": .posted
            case "DELETED": .deleted
            case "VOIDED": .voided
            case "ARCHIVED": .archived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "DRAFT"
        case .posted: "POSTED"
        case .deleted: "DELETED"
        case .voided: "VOIDED"
        case .archived: "ARCHIVED"
        case .other(let value): value
        }
    }
}

extension Xero.Accounting.ManualJournal {
    public enum LineAmountTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exclusive
        case inclusive
        case noTax
        case other(String)
    }
}

extension Xero.Accounting.ManualJournal {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case posted
        case deleted
        case voided
        case archived
        case other(String)
    }
}
