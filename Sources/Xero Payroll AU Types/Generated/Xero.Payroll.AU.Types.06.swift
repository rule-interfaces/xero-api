public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.AU {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EarningsRate: Hashable, Sendable, JSON.Coded {
        @Named("IsQualifyingEarnings")
        public var isQualifyingEarnings: Bool
        @Named("Name")
        public var name: String?
        @Named("AccountCode")
        public var accountCode: String?
        @Named("TypeOfUnits")
        public var typeOfUnits: String?
        @Named("IsExemptFromTax")
        public var isExemptFromTax: Bool?
        @Named("IsExemptFromSuper")
        public var isExemptFromSuper: Bool?
        @Named("IsReportableAsW1")
        public var isReportableAsW1: Bool?
        @Named("AllowanceContributesToAnnualLeaveRate")
        public var allowanceContributesToAnnualLeaveRate: Bool?
        @Named("AllowanceContributesToOvertimeRate")
        public var allowanceContributesToOvertimeRate: Bool?
        @Named("EarningsType")
        public var earningsType: Xero.Payroll.AU.EarningsRate.EarningsType?
        @Named("EarningsRateID")
        public var earningsRateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("RateType")
        public var rateType: Xero.Payroll.AU.EarningsRate.RateType?
        @Named("RatePerUnit")
        public var ratePerUnit: String?
        @Named("Multiplier")
        public var multiplier: Double?
        @Named("AccrueLeave")
        public var accrueLeave: Bool?
        @Named("Amount")
        public var amount: Double?
        @Named("EmploymentTerminationPaymentType")
        public var employmentTerminationPaymentType: Xero.Payroll.AU.EarningsRate.EmploymentTerminationPaymentType?
        @Named("UpdatedDateUTC")
        public var updatedDateUtc: String?
        @Named("CurrentRecord")
        public var currentRecord: Bool?
        @Named("AllowanceType")
        public var allowanceType: Xero.Payroll.AU.EarningsRate.AllowanceType?
        @Named("AllowanceCategory")
        public var allowanceCategory: Xero.Payroll.AU.EarningsRate.AllowanceCategory?

        public init(
            isQualifyingEarnings: Bool,
            name: String? = nil,
            accountCode: String? = nil,
            typeOfUnits: String? = nil,
            isExemptFromTax: Bool? = nil,
            isExemptFromSuper: Bool? = nil,
            isReportableAsW1: Bool? = nil,
            allowanceContributesToAnnualLeaveRate: Bool? = nil,
            allowanceContributesToOvertimeRate: Bool? = nil,
            earningsType: Xero.Payroll.AU.EarningsRate.EarningsType? = nil,
            earningsRateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            rateType: Xero.Payroll.AU.EarningsRate.RateType? = nil,
            ratePerUnit: String? = nil,
            multiplier: Double? = nil,
            accrueLeave: Bool? = nil,
            amount: Double? = nil,
            employmentTerminationPaymentType: Xero.Payroll.AU.EarningsRate.EmploymentTerminationPaymentType? = nil,
            updatedDateUtc: String? = nil,
            currentRecord: Bool? = nil,
            allowanceType: Xero.Payroll.AU.EarningsRate.AllowanceType? = nil,
            allowanceCategory: Xero.Payroll.AU.EarningsRate.AllowanceCategory? = nil
        ) {
            self.isQualifyingEarnings = isQualifyingEarnings
            self.name = name
            self.accountCode = accountCode
            self.typeOfUnits = typeOfUnits
            self.isExemptFromTax = isExemptFromTax
            self.isExemptFromSuper = isExemptFromSuper
            self.isReportableAsW1 = isReportableAsW1
            self.allowanceContributesToAnnualLeaveRate = allowanceContributesToAnnualLeaveRate
            self.allowanceContributesToOvertimeRate = allowanceContributesToOvertimeRate
            self.earningsType = earningsType
            self.earningsRateId = earningsRateId
            self.rateType = rateType
            self.ratePerUnit = ratePerUnit
            self.multiplier = multiplier
            self.accrueLeave = accrueLeave
            self.amount = amount
            self.employmentTerminationPaymentType = employmentTerminationPaymentType
            self.updatedDateUtc = updatedDateUtc
            self.currentRecord = currentRecord
            self.allowanceType = allowanceType
            self.allowanceCategory = allowanceCategory
        }
    }
}

extension Xero.Payroll.AU.EarningsRate.EarningsType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FIXED": .fixed
            case "ORDINARYTIMEEARNINGS": .ordinarytimeearnings
            case "OVERTIMEEARNINGS": .overtimeearnings
            case "ALLOWANCE": .allowance
            case "LUMPSUMD": .lumpsumd
            case "EMPLOYMENTTERMINATIONPAYMENT": .employmentterminationpayment
            case "LUMPSUMA": .lumpsuma
            case "LUMPSUMB": .lumpsumb
            case "BONUSESANDCOMMISSIONS": .bonusesandcommissions
            case "LUMPSUME": .lumpsume
            case "LUMPSUMW": .lumpsumw
            case "DIRECTORSFEES": .directorsfees
            case "PAIDPARENTALLEAVE": .paidparentalleave
            case "WORKERSCOMPENSATION": .workerscompensation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fixed: "FIXED"
        case .ordinarytimeearnings: "ORDINARYTIMEEARNINGS"
        case .overtimeearnings: "OVERTIMEEARNINGS"
        case .allowance: "ALLOWANCE"
        case .lumpsumd: "LUMPSUMD"
        case .employmentterminationpayment: "EMPLOYMENTTERMINATIONPAYMENT"
        case .lumpsuma: "LUMPSUMA"
        case .lumpsumb: "LUMPSUMB"
        case .bonusesandcommissions: "BONUSESANDCOMMISSIONS"
        case .lumpsume: "LUMPSUME"
        case .lumpsumw: "LUMPSUMW"
        case .directorsfees: "DIRECTORSFEES"
        case .paidparentalleave: "PAIDPARENTALLEAVE"
        case .workerscompensation: "WORKERSCOMPENSATION"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.AU.EarningsRate.RateType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FIXEDAMOUNT": .fixedamount
            case "MULTIPLE": .multiple
            case "RATEPERUNIT": .rateperunit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fixedamount: "FIXEDAMOUNT"
        case .multiple: "MULTIPLE"
        case .rateperunit: "RATEPERUNIT"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.AU.EarningsRate.EmploymentTerminationPaymentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "O": .o
            case "R": .r
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .o: "O"
        case .r: "R"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.AU.EarningsRate.AllowanceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CAR": .car
            case "TRANSPORT": .transport
            case "LAUNDRY": .laundry
            case "MEALS": .meals
            case "TRAVEL": .travel
            case "OTHER": .other
            case "TOOLS": .tools
            case "TASKS": .tasks
            case "QUALIFICATIONS": .qualifications
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .car: "CAR"
        case .transport: "TRANSPORT"
        case .laundry: "LAUNDRY"
        case .meals: "MEALS"
        case .travel: "TRAVEL"
        case .other: "OTHER"
        case .tools: "TOOLS"
        case .tasks: "TASKS"
        case .qualifications: "QUALIFICATIONS"
        case .otherValue(let value): value
        }
    }
}

extension Xero.Payroll.AU.EarningsRate.AllowanceCategory {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NONDEDUCTIBLE": .nondeductible
            case "UNIFORM": .uniform
            case "PRIVATEVEHICLE": .privatevehicle
            case "HOMEOFFICE": .homeoffice
            case "TRANSPORT": .transport
            case "GENERAL": .general
            case "OTHER": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .nondeductible: "NONDEDUCTIBLE"
        case .uniform: "UNIFORM"
        case .privatevehicle: "PRIVATEVEHICLE"
        case .homeoffice: "HOMEOFFICE"
        case .transport: "TRANSPORT"
        case .general: "GENERAL"
        case .other: "OTHER"
        case .otherValue(let value): value
        }
    }
}

extension Xero.Payroll.AU.EarningsRate {
    public enum EarningsType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixed
        case ordinarytimeearnings
        case overtimeearnings
        case allowance
        case lumpsumd
        case employmentterminationpayment
        case lumpsuma
        case lumpsumb
        case bonusesandcommissions
        case lumpsume
        case lumpsumw
        case directorsfees
        case paidparentalleave
        case workerscompensation
        case other(String)
    }
}

extension Xero.Payroll.AU.EarningsRate {
    public enum RateType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedamount
        case multiple
        case rateperunit
        case other(String)
    }
}

extension Xero.Payroll.AU.EarningsRate {
    public enum EmploymentTerminationPaymentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case o
        case r
        case other(String)
    }
}

extension Xero.Payroll.AU.EarningsRate {
    public enum AllowanceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case car
        case transport
        case laundry
        case meals
        case travel
        case other
        case tools
        case tasks
        case qualifications
        case otherValue(String)
    }
}

extension Xero.Payroll.AU.EarningsRate {
    public enum AllowanceCategory: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nondeductible
        case uniform
        case privatevehicle
        case homeoffice
        case transport
        case general
        case other
        case otherValue(String)
    }
}
