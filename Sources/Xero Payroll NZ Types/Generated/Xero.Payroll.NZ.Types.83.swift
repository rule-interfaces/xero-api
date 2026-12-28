public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reimbursement: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("accountID")
        public var accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("reimbursementID")
        public var reimbursementId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("currentRecord")
        public var currentRecord: Bool?
        @Named("reimbursementCategory")
        public var reimbursementCategory: Xero.Payroll.NZ.Reimbursement.ReimbursementCategory?
        @Named("calculationType")
        public var calculationType: Xero.Payroll.NZ.Reimbursement.CalculationType?
        @Named("standardAmount")
        public var standardAmount: String?
        @Named("standardTypeOfUnits")
        public var standardTypeOfUnits: Xero.Payroll.NZ.Reimbursement.StandardTypeOfUnits?
        @Named("standardRatePerUnit")
        public var standardRatePerUnit: Double?

        public init(
            name: String,
            accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            reimbursementId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            currentRecord: Bool? = nil,
            reimbursementCategory: Xero.Payroll.NZ.Reimbursement.ReimbursementCategory? = nil,
            calculationType: Xero.Payroll.NZ.Reimbursement.CalculationType? = nil,
            standardAmount: String? = nil,
            standardTypeOfUnits: Xero.Payroll.NZ.Reimbursement.StandardTypeOfUnits? = nil,
            standardRatePerUnit: Double? = nil
        ) {
            self.name = name
            self.accountId = accountId
            self.reimbursementId = reimbursementId
            self.currentRecord = currentRecord
            self.reimbursementCategory = reimbursementCategory
            self.calculationType = calculationType
            self.standardAmount = standardAmount
            self.standardTypeOfUnits = standardTypeOfUnits
            self.standardRatePerUnit = standardRatePerUnit
        }
    }
}

extension Xero.Payroll.NZ.Reimbursement.ReimbursementCategory {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GST": .gst
            case "NoGST": .noGst
            case "GSTInclusive": .gstInclusive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gst: "GST"
        case .noGst: "NoGST"
        case .gstInclusive: "GSTInclusive"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.NZ.Reimbursement.CalculationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Unknown": .unknown
            case "FixedAmount": .fixedAmount
            case "RatePerUnit": .ratePerUnit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknown: "Unknown"
        case .fixedAmount: "FixedAmount"
        case .ratePerUnit: "RatePerUnit"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.NZ.Reimbursement.StandardTypeOfUnits {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Hours": .hours
            case "km": .km
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hours: "Hours"
        case .km: "km"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.NZ.Reimbursement {
    public enum ReimbursementCategory: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gst
        case noGst
        case gstInclusive
        case other(String)
    }
}

extension Xero.Payroll.NZ.Reimbursement {
    public enum CalculationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case fixedAmount
        case ratePerUnit
        case other(String)
    }
}

extension Xero.Payroll.NZ.Reimbursement {
    public enum StandardTypeOfUnits: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hours
        case km
        case other(String)
    }
}
