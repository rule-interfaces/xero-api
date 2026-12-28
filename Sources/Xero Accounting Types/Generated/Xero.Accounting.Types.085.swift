public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Journal: Hashable, Sendable, JSON.Coded {
        @Named("JournalID")
        public var journalId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("JournalDate")
        public var journalDate: String?
        @Named("JournalNumber")
        public var journalNumber: Int64?
        @Named("CreatedDateUTC")
        public var createdDateUtc: String?
        @Named("Reference")
        public var reference: String?
        @Named("SourceID")
        public var sourceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("SourceType")
        public var sourceType: Xero.Accounting.Journal.SourceType?
        @Named("JournalLines")
        public var journalLines: [Xero.Accounting.JournalLine]?

        public init(
            journalId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            journalDate: String? = nil,
            journalNumber: Int64? = nil,
            createdDateUtc: String? = nil,
            reference: String? = nil,
            sourceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            sourceType: Xero.Accounting.Journal.SourceType? = nil,
            journalLines: [Xero.Accounting.JournalLine]? = nil
        ) {
            self.journalId = journalId
            self.journalDate = journalDate
            self.journalNumber = journalNumber
            self.createdDateUtc = createdDateUtc
            self.reference = reference
            self.sourceId = sourceId
            self.sourceType = sourceType
            self.journalLines = journalLines
        }
    }
}

extension Xero.Accounting.Journal.SourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACCREC": .accrec
            case "ACCPAY": .accpay
            case "ACCRECCREDIT": .accreccredit
            case "ACCPAYCREDIT": .accpaycredit
            case "ACCRECPAYMENT": .accrecpayment
            case "ACCPAYPAYMENT": .accpaypayment
            case "ARCREDITPAYMENT": .arcreditpayment
            case "APCREDITPAYMENT": .apcreditpayment
            case "CASHREC": .cashrec
            case "CASHPAID": .cashpaid
            case "TRANSFER": .transfer
            case "ARPREPAYMENT": .arprepayment
            case "APPREPAYMENT": .apprepayment
            case "AROVERPAYMENT": .aroverpayment
            case "APOVERPAYMENT": .apoverpayment
            case "EXPCLAIM": .expclaim
            case "EXPPAYMENT": .exppayment
            case "MANJOURNAL": .manjournal
            case "PAYSLIP": .payslip
            case "WAGEPAYABLE": .wagepayable
            case "INTEGRATEDPAYROLLPE": .integratedpayrollpe
            case "INTEGRATEDPAYROLLPT": .integratedpayrollpt
            case "EXTERNALSPENDMONEY": .externalspendmoney
            case "INTEGRATEDPAYROLLPTPAYMENT": .integratedpayrollptpayment
            case "INTEGRATEDPAYROLLCN": .integratedpayrollcn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accrec: "ACCREC"
        case .accpay: "ACCPAY"
        case .accreccredit: "ACCRECCREDIT"
        case .accpaycredit: "ACCPAYCREDIT"
        case .accrecpayment: "ACCRECPAYMENT"
        case .accpaypayment: "ACCPAYPAYMENT"
        case .arcreditpayment: "ARCREDITPAYMENT"
        case .apcreditpayment: "APCREDITPAYMENT"
        case .cashrec: "CASHREC"
        case .cashpaid: "CASHPAID"
        case .transfer: "TRANSFER"
        case .arprepayment: "ARPREPAYMENT"
        case .apprepayment: "APPREPAYMENT"
        case .aroverpayment: "AROVERPAYMENT"
        case .apoverpayment: "APOVERPAYMENT"
        case .expclaim: "EXPCLAIM"
        case .exppayment: "EXPPAYMENT"
        case .manjournal: "MANJOURNAL"
        case .payslip: "PAYSLIP"
        case .wagepayable: "WAGEPAYABLE"
        case .integratedpayrollpe: "INTEGRATEDPAYROLLPE"
        case .integratedpayrollpt: "INTEGRATEDPAYROLLPT"
        case .externalspendmoney: "EXTERNALSPENDMONEY"
        case .integratedpayrollptpayment: "INTEGRATEDPAYROLLPTPAYMENT"
        case .integratedpayrollcn: "INTEGRATEDPAYROLLCN"
        case .other(let value): value
        }
    }
}

extension Xero.Accounting.Journal {
    public enum SourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accrec
        case accpay
        case accreccredit
        case accpaycredit
        case accrecpayment
        case accpaypayment
        case arcreditpayment
        case apcreditpayment
        case cashrec
        case cashpaid
        case transfer
        case arprepayment
        case apprepayment
        case aroverpayment
        case apoverpayment
        case expclaim
        case exppayment
        case manjournal
        case payslip
        case wagepayable
        case integratedpayrollpe
        case integratedpayrollpt
        case externalspendmoney
        case integratedpayrollptpayment
        case integratedpayrollcn
        case other(String)
    }
}
