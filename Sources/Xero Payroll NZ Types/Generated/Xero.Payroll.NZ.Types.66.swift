public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmployeeTax: Hashable, Sendable, JSON.Coded {
        @Named("irdNumber")
        public var irdNumber: String?
        @Named("taxCode")
        public var taxCode: Xero.Payroll.NZ.EmployeeTax.TaxCode?
        @Named("specialTaxRatePercentage")
        public var specialTaxRatePercentage: Double?
        @Named("hasSpecialStudentLoanRate")
        public var hasSpecialStudentLoanRate: Bool?
        @Named("specialStudentLoanRatePercentage")
        public var specialStudentLoanRatePercentage: Double?
        @Named("isEligibleForKiwiSaver")
        public var isEligibleForKiwiSaver: Bool?
        @Named("esctRatePercentage")
        public var esctRatePercentage: Double?
        @Named("kiwiSaverContributions")
        public var kiwiSaverContributions: Xero.Payroll.NZ.EmployeeTax.KiwiSaverContributions?
        @Named("kiwiSaverStatus")
        public var kiwiSaverStatus: Xero.Payroll.NZ.EmployeeTax.KiwiSaverStatus?
        @Named("kiwiSaverEmployeeContributionRatePercentage")
        public var kiwiSaverEmployeeContributionRatePercentage: Double?
        @Named("kiwiSaverEmployerContributionRatePercentage")
        public var kiwiSaverEmployerContributionRatePercentage: Double?
        @Named("kiwiSaverEmployerSalarySacrificeContributionRatePercentage")
        public var kiwiSaverEmployerSalarySacrificeContributionRatePercentage: Double?
        @Named("kiwiSaverOptOutDate")
        public var kiwiSaverOptOutDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("kiwiSaverContributionHolidayEndDate")
        public var kiwiSaverContributionHolidayEndDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("hasStudentLoanBalance")
        public var hasStudentLoanBalance: Bool?
        @Named("studentLoanBalance")
        public var studentLoanBalance: Double?
        @Named("studentLoanAsAt")
        public var studentLoanAsAt: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("registeredForGST")
        public var registeredForGst: Bool?

        public init(
            irdNumber: String? = nil,
            taxCode: Xero.Payroll.NZ.EmployeeTax.TaxCode? = nil,
            specialTaxRatePercentage: Double? = nil,
            hasSpecialStudentLoanRate: Bool? = nil,
            specialStudentLoanRatePercentage: Double? = nil,
            isEligibleForKiwiSaver: Bool? = nil,
            esctRatePercentage: Double? = nil,
            kiwiSaverContributions: Xero.Payroll.NZ.EmployeeTax.KiwiSaverContributions? = nil,
            kiwiSaverStatus: Xero.Payroll.NZ.EmployeeTax.KiwiSaverStatus? = nil,
            kiwiSaverEmployeeContributionRatePercentage: Double? = nil,
            kiwiSaverEmployerContributionRatePercentage: Double? = nil,
            kiwiSaverEmployerSalarySacrificeContributionRatePercentage: Double? = nil,
            kiwiSaverOptOutDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            kiwiSaverContributionHolidayEndDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            hasStudentLoanBalance: Bool? = nil,
            studentLoanBalance: Double? = nil,
            studentLoanAsAt: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            registeredForGst: Bool? = nil
        ) {
            self.irdNumber = irdNumber
            self.taxCode = taxCode
            self.specialTaxRatePercentage = specialTaxRatePercentage
            self.hasSpecialStudentLoanRate = hasSpecialStudentLoanRate
            self.specialStudentLoanRatePercentage = specialStudentLoanRatePercentage
            self.isEligibleForKiwiSaver = isEligibleForKiwiSaver
            self.esctRatePercentage = esctRatePercentage
            self.kiwiSaverContributions = kiwiSaverContributions
            self.kiwiSaverStatus = kiwiSaverStatus
            self.kiwiSaverEmployeeContributionRatePercentage = kiwiSaverEmployeeContributionRatePercentage
            self.kiwiSaverEmployerContributionRatePercentage = kiwiSaverEmployerContributionRatePercentage
            self.kiwiSaverEmployerSalarySacrificeContributionRatePercentage = kiwiSaverEmployerSalarySacrificeContributionRatePercentage
            self.kiwiSaverOptOutDate = kiwiSaverOptOutDate
            self.kiwiSaverContributionHolidayEndDate = kiwiSaverContributionHolidayEndDate
            self.hasStudentLoanBalance = hasStudentLoanBalance
            self.studentLoanBalance = studentLoanBalance
            self.studentLoanAsAt = studentLoanAsAt
            self.registeredForGst = registeredForGst
        }
    }
}

extension Xero.Payroll.NZ.EmployeeTax.TaxCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ND": .nd
            case "M": .m
            case "ME": .me
            case "MSL": .msl
            case "MESL": .mesl
            case "SB": .sb
            case "S": .s
            case "SH": .sh
            case "ST": .st
            case "SBSL": .sbsl
            case "SSL": .ssl
            case "SHSL": .shsl
            case "STSL": .stsl
            case "WT": .wt
            case "CAE": .cae
            case "EDW": .edw
            case "NSW": .nsw
            case "STC": .stc
            case "STCSL": .stcsl
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .nd: "ND"
        case .m: "M"
        case .me: "ME"
        case .msl: "MSL"
        case .mesl: "MESL"
        case .sb: "SB"
        case .s: "S"
        case .sh: "SH"
        case .st: "ST"
        case .sbsl: "SBSL"
        case .ssl: "SSL"
        case .shsl: "SHSL"
        case .stsl: "STSL"
        case .wt: "WT"
        case .cae: "CAE"
        case .edw: "EDW"
        case .nsw: "NSW"
        case .stc: "STC"
        case .stcsl: "STCSL"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.NZ.EmployeeTax.KiwiSaverContributions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MakeContributions": .makeContributions
            case "OptOut": .optOut
            case "OnAContributionsHoliday": .onAContributionsHoliday
            case "OnASavingsSuspension": .onASavingsSuspension
            case "NotCurrentlyAKiwiSaverMember": .notCurrentlyAKiwiSaverMember
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .makeContributions: "MakeContributions"
        case .optOut: "OptOut"
        case .onAContributionsHoliday: "OnAContributionsHoliday"
        case .onASavingsSuspension: "OnASavingsSuspension"
        case .notCurrentlyAKiwiSaverMember: "NotCurrentlyAKiwiSaverMember"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.NZ.EmployeeTax.KiwiSaverStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ActiveKiwiSaverMember": .activeKiwiSaverMember
            case "AutomaticallyEnrolledIntoKiwiSaver": .automaticallyEnrolledIntoKiwiSaver
            case "EmployedForLessThan28Days": .employedForLessThan28Days
            case "NotRequiredToBeAutomaticallyEnrolled": .notRequiredToBeAutomaticallyEnrolled
            case "OptedIntoKiwiSaver": .optedIntoKiwiSaver
            case "NotEligibleForKiwiSaver": .notEligibleForKiwiSaver
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .activeKiwiSaverMember: "ActiveKiwiSaverMember"
        case .automaticallyEnrolledIntoKiwiSaver: "AutomaticallyEnrolledIntoKiwiSaver"
        case .employedForLessThan28Days: "EmployedForLessThan28Days"
        case .notRequiredToBeAutomaticallyEnrolled: "NotRequiredToBeAutomaticallyEnrolled"
        case .optedIntoKiwiSaver: "OptedIntoKiwiSaver"
        case .notEligibleForKiwiSaver: "NotEligibleForKiwiSaver"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.NZ.EmployeeTax {
    public enum TaxCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nd
        case m
        case me
        case msl
        case mesl
        case sb
        case s
        case sh
        case st
        case sbsl
        case ssl
        case shsl
        case stsl
        case wt
        case cae
        case edw
        case nsw
        case stc
        case stcsl
        case other(String)
    }
}

extension Xero.Payroll.NZ.EmployeeTax {
    public enum KiwiSaverContributions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case makeContributions
        case optOut
        case onAContributionsHoliday
        case onASavingsSuspension
        case notCurrentlyAKiwiSaverMember
        case other(String)
    }
}

extension Xero.Payroll.NZ.EmployeeTax {
    public enum KiwiSaverStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case activeKiwiSaverMember
        case automaticallyEnrolledIntoKiwiSaver
        case employedForLessThan28Days
        case notRequiredToBeAutomaticallyEnrolled
        case optedIntoKiwiSaver
        case notEligibleForKiwiSaver
        case other(String)
    }
}
