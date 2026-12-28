public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JournalLine: Hashable, Sendable, JSON.Coded {
        @Named("JournalLineID")
        public var journalLineId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("AccountID")
        public var accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("AccountCode")
        public var accountCode: String?
        @Named("AccountType")
        public var accountType: Xero.Accounting.JournalLine.AccountType?
        @Named("AccountName")
        public var accountName: String?
        @Named("Description")
        public var description: String?
        @Named("NetAmount")
        public var netAmount: Double?
        @Named("GrossAmount")
        public var grossAmount: Double?
        @Named("TaxAmount")
        public var taxAmount: Double?
        @Named("TaxType")
        public var taxType: String?
        @Named("TaxName")
        public var taxName: String?
        @Named("TrackingCategories")
        public var trackingCategories: [Xero.Accounting.TrackingCategory]?

        public init(
            journalLineId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            accountCode: String? = nil,
            accountType: Xero.Accounting.JournalLine.AccountType? = nil,
            accountName: String? = nil,
            description: String? = nil,
            netAmount: Double? = nil,
            grossAmount: Double? = nil,
            taxAmount: Double? = nil,
            taxType: String? = nil,
            taxName: String? = nil,
            trackingCategories: [Xero.Accounting.TrackingCategory]? = nil
        ) {
            self.journalLineId = journalLineId
            self.accountId = accountId
            self.accountCode = accountCode
            self.accountType = accountType
            self.accountName = accountName
            self.description = description
            self.netAmount = netAmount
            self.grossAmount = grossAmount
            self.taxAmount = taxAmount
            self.taxType = taxType
            self.taxName = taxName
            self.trackingCategories = trackingCategories
        }
    }
}

extension Xero.Accounting.JournalLine.AccountType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BANK": .bank
            case "CURRENT": .current
            case "CURRLIAB": .currliab
            case "DEPRECIATN": .depreciatn
            case "DIRECTCOSTS": .directcosts
            case "EQUITY": .equity
            case "EXPENSE": .expense
            case "FIXED": .fixed
            case "INVENTORY": .inventory
            case "LIABILITY": .liability
            case "NONCURRENT": .noncurrent
            case "OTHERINCOME": .otherincome
            case "OVERHEADS": .overheads
            case "PREPAYMENT": .prepayment
            case "REVENUE": .revenue
            case "SALES": .sales
            case "TERMLIAB": .termliab
            case "PAYG": .payg
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bank: "BANK"
        case .current: "CURRENT"
        case .currliab: "CURRLIAB"
        case .depreciatn: "DEPRECIATN"
        case .directcosts: "DIRECTCOSTS"
        case .equity: "EQUITY"
        case .expense: "EXPENSE"
        case .fixed: "FIXED"
        case .inventory: "INVENTORY"
        case .liability: "LIABILITY"
        case .noncurrent: "NONCURRENT"
        case .otherincome: "OTHERINCOME"
        case .overheads: "OVERHEADS"
        case .prepayment: "PREPAYMENT"
        case .revenue: "REVENUE"
        case .sales: "SALES"
        case .termliab: "TERMLIAB"
        case .payg: "PAYG"
        case .other(let value): value
        }
    }
}

extension Xero.Accounting.JournalLine {
    public enum AccountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bank
        case current
        case currliab
        case depreciatn
        case directcosts
        case equity
        case expense
        case fixed
        case inventory
        case liability
        case noncurrent
        case otherincome
        case overheads
        case prepayment
        case revenue
        case sales
        case termliab
        case payg
        case other(String)
    }
}
