public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.AU {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxDeclaration: Hashable, Sendable, JSON.Coded {
        @Named("EmployeeID")
        public var employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("EmploymentBasis")
        public var employmentBasis: Xero.Payroll.AU.TaxDeclaration.EmploymentBasis?
        @Named("TFNExemptionType")
        public var tfnExemptionType: Xero.Payroll.AU.TaxDeclaration.TFNExemptionType?
        @Named("TaxFileNumber")
        public var taxFileNumber: String?
        @Named("ABN")
        public var abn: String?
        @Named("AustralianResidentForTaxPurposes")
        public var australianResidentForTaxPurposes: Bool?
        @Named("ResidencyStatus")
        public var residencyStatus: Xero.Payroll.AU.TaxDeclaration.ResidencyStatus?
        @Named("TaxScaleType")
        public var taxScaleType: Xero.Payroll.AU.TaxDeclaration.TaxScaleType?
        @Named("WorkCondition")
        public var workCondition: Xero.Payroll.AU.TaxDeclaration.WorkCondition?
        @Named("SeniorMaritalStatus")
        public var seniorMaritalStatus: Xero.Payroll.AU.TaxDeclaration.SeniorMaritalStatus?
        @Named("TaxFreeThresholdClaimed")
        public var taxFreeThresholdClaimed: Bool?
        @Named("TaxOffsetEstimatedAmount")
        public var taxOffsetEstimatedAmount: Double?
        @Named("HasHELPDebt")
        public var hasHelpDebt: Bool?
        @Named("HasSFSSDebt")
        public var hasSfssDebt: Bool?
        @Named("HasTradeSupportLoanDebt")
        public var hasTradeSupportLoanDebt: Bool?
        @Named("UpwardVariationTaxWithholdingAmount")
        public var upwardVariationTaxWithholdingAmount: Double?
        @Named("EligibleToReceiveLeaveLoading")
        public var eligibleToReceiveLeaveLoading: Bool?
        @Named("ApprovedWithholdingVariationPercentage")
        public var approvedWithholdingVariationPercentage: Double?
        @Named("HasStudentStartupLoan")
        public var hasStudentStartupLoan: Bool?
        @Named("HasLoanOrStudentDebt")
        public var hasLoanOrStudentDebt: Bool?
        @Named("UpdatedDateUTC")
        public var updatedDateUtc: String?
        @Named("IncludeLeaveLoadingInQualifyingEarnings")
        public var includeLeaveLoadingInQualifyingEarnings: Bool?

        public init(
            employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            employmentBasis: Xero.Payroll.AU.TaxDeclaration.EmploymentBasis? = nil,
            tfnExemptionType: Xero.Payroll.AU.TaxDeclaration.TFNExemptionType? = nil,
            taxFileNumber: String? = nil,
            abn: String? = nil,
            australianResidentForTaxPurposes: Bool? = nil,
            residencyStatus: Xero.Payroll.AU.TaxDeclaration.ResidencyStatus? = nil,
            taxScaleType: Xero.Payroll.AU.TaxDeclaration.TaxScaleType? = nil,
            workCondition: Xero.Payroll.AU.TaxDeclaration.WorkCondition? = nil,
            seniorMaritalStatus: Xero.Payroll.AU.TaxDeclaration.SeniorMaritalStatus? = nil,
            taxFreeThresholdClaimed: Bool? = nil,
            taxOffsetEstimatedAmount: Double? = nil,
            hasHelpDebt: Bool? = nil,
            hasSfssDebt: Bool? = nil,
            hasTradeSupportLoanDebt: Bool? = nil,
            upwardVariationTaxWithholdingAmount: Double? = nil,
            eligibleToReceiveLeaveLoading: Bool? = nil,
            approvedWithholdingVariationPercentage: Double? = nil,
            hasStudentStartupLoan: Bool? = nil,
            hasLoanOrStudentDebt: Bool? = nil,
            updatedDateUtc: String? = nil,
            includeLeaveLoadingInQualifyingEarnings: Bool? = nil
        ) {
            self.employeeId = employeeId
            self.employmentBasis = employmentBasis
            self.tfnExemptionType = tfnExemptionType
            self.taxFileNumber = taxFileNumber
            self.abn = abn
            self.australianResidentForTaxPurposes = australianResidentForTaxPurposes
            self.residencyStatus = residencyStatus
            self.taxScaleType = taxScaleType
            self.workCondition = workCondition
            self.seniorMaritalStatus = seniorMaritalStatus
            self.taxFreeThresholdClaimed = taxFreeThresholdClaimed
            self.taxOffsetEstimatedAmount = taxOffsetEstimatedAmount
            self.hasHelpDebt = hasHelpDebt
            self.hasSfssDebt = hasSfssDebt
            self.hasTradeSupportLoanDebt = hasTradeSupportLoanDebt
            self.upwardVariationTaxWithholdingAmount = upwardVariationTaxWithholdingAmount
            self.eligibleToReceiveLeaveLoading = eligibleToReceiveLeaveLoading
            self.approvedWithholdingVariationPercentage = approvedWithholdingVariationPercentage
            self.hasStudentStartupLoan = hasStudentStartupLoan
            self.hasLoanOrStudentDebt = hasLoanOrStudentDebt
            self.updatedDateUtc = updatedDateUtc
            self.includeLeaveLoadingInQualifyingEarnings = includeLeaveLoadingInQualifyingEarnings
        }
    }
}

extension Xero.Payroll.AU.TaxDeclaration.EmploymentBasis {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FULLTIME": .fulltime
            case "PARTTIME": .parttime
            case "CASUAL": .casual
            case "LABOURHIRE": .labourhire
            case "SUPERINCOMESTREAM": .superincomestream
            case "NONEMPLOYEE": .nonemployee
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fulltime: "FULLTIME"
        case .parttime: "PARTTIME"
        case .casual: "CASUAL"
        case .labourhire: "LABOURHIRE"
        case .superincomestream: "SUPERINCOMESTREAM"
        case .nonemployee: "NONEMPLOYEE"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.AU.TaxDeclaration.TFNExemptionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NOTQUOTED": .notquoted
            case "PENDING": .pending
            case "PENSIONER": .pensioner
            case "UNDER18": .under18
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notquoted: "NOTQUOTED"
        case .pending: "PENDING"
        case .pensioner: "PENSIONER"
        case .under18: "UNDER18"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.AU.TaxDeclaration.ResidencyStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUSTRALIANRESIDENT": .australianresident
            case "FOREIGNRESIDENT": .foreignresident
            case "WORKINGHOLIDAYMAKER": .workingholidaymaker
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .australianresident: "AUSTRALIANRESIDENT"
        case .foreignresident: "FOREIGNRESIDENT"
        case .workingholidaymaker: "WORKINGHOLIDAYMAKER"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.AU.TaxDeclaration.TaxScaleType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "REGULAR": .regular
            case "ACTORSARTISTSENTERTAINERS": .actorsartistsentertainers
            case "HORTICULTURISTORSHEARER": .horticulturistorshearer
            case "SENIORORPENSIONER": .seniororpensioner
            case "WORKINGHOLIDAYMAKER": .workingholidaymaker
            case "FOREIGN": .foreign
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .regular: "REGULAR"
        case .actorsartistsentertainers: "ACTORSARTISTSENTERTAINERS"
        case .horticulturistorshearer: "HORTICULTURISTORSHEARER"
        case .seniororpensioner: "SENIORORPENSIONER"
        case .workingholidaymaker: "WORKINGHOLIDAYMAKER"
        case .foreign: "FOREIGN"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.AU.TaxDeclaration.WorkCondition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PROMOTIONAL": .promotional
            case "THREELESSPERFORMANCESPERWEEK": .threelessperformancesperweek
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .promotional: "PROMOTIONAL"
        case .threelessperformancesperweek: "THREELESSPERFORMANCESPERWEEK"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.AU.TaxDeclaration.SeniorMaritalStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MEMBEROFCOUPLE": .memberofcouple
            case "MEMBEROFILLNESSSEPARATEDCOUPLE": .memberofillnessseparatedcouple
            case "SINGLE": .single
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .memberofcouple: "MEMBEROFCOUPLE"
        case .memberofillnessseparatedcouple: "MEMBEROFILLNESSSEPARATEDCOUPLE"
        case .single: "SINGLE"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.AU.TaxDeclaration {
    public enum EmploymentBasis: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fulltime
        case parttime
        case casual
        case labourhire
        case superincomestream
        case nonemployee
        case other(String)
    }
}

extension Xero.Payroll.AU.TaxDeclaration {
    public enum TFNExemptionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notquoted
        case pending
        case pensioner
        case under18
        case other(String)
    }
}

extension Xero.Payroll.AU.TaxDeclaration {
    public enum ResidencyStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case australianresident
        case foreignresident
        case workingholidaymaker
        case other(String)
    }
}

extension Xero.Payroll.AU.TaxDeclaration {
    public enum TaxScaleType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case regular
        case actorsartistsentertainers
        case horticulturistorshearer
        case seniororpensioner
        case workingholidaymaker
        case foreign
        case other(String)
    }
}

extension Xero.Payroll.AU.TaxDeclaration {
    public enum WorkCondition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case promotional
        case threelessperformancesperweek
        case none
        case other(String)
    }
}

extension Xero.Payroll.AU.TaxDeclaration {
    public enum SeniorMaritalStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case memberofcouple
        case memberofillnessseparatedcouple
        case single
        case other(String)
    }
}
