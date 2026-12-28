public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.UK {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deduction: Hashable, Sendable, JSON.Coded {
        @Named("deductionName")
        public var deductionName: String
        @Named("liabilityAccountId")
        public var liabilityAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("deductionId")
        public var deductionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("deductionCategory")
        public var deductionCategory: Xero.Payroll.UK.Deduction.DeductionCategory?
        @Named("currentRecord")
        public var currentRecord: Bool?
        @Named("standardAmount")
        public var standardAmount: Double?
        @Named("reducesSuperLiability")
        public var reducesSuperLiability: Bool?
        @Named("reducesTaxLiability")
        public var reducesTaxLiability: Bool?
        @Named("calculationType")
        public var calculationType: Xero.Payroll.UK.Deduction.CalculationType?
        public var percentage: Double?
        @Named("subjectToNIC")
        public var subjectToNic: Bool?
        @Named("subjectToTax")
        public var subjectToTax: Bool?
        @Named("isReducedByBasicRate")
        public var isReducedByBasicRate: Bool?
        @Named("applyToPensionCalculations")
        public var applyToPensionCalculations: Bool?
        @Named("isCalculatingOnQualifyingEarnings")
        public var isCalculatingOnQualifyingEarnings: Bool?
        @Named("isPension")
        public var isPension: Bool?

        public init(
            deductionName: String,
            liabilityAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            deductionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            deductionCategory: Xero.Payroll.UK.Deduction.DeductionCategory? = nil,
            currentRecord: Bool? = nil,
            standardAmount: Double? = nil,
            reducesSuperLiability: Bool? = nil,
            reducesTaxLiability: Bool? = nil,
            calculationType: Xero.Payroll.UK.Deduction.CalculationType? = nil,
            percentage: Double? = nil,
            subjectToNic: Bool? = nil,
            subjectToTax: Bool? = nil,
            isReducedByBasicRate: Bool? = nil,
            applyToPensionCalculations: Bool? = nil,
            isCalculatingOnQualifyingEarnings: Bool? = nil,
            isPension: Bool? = nil
        ) {
            self.deductionName = deductionName
            self.liabilityAccountId = liabilityAccountId
            self.deductionId = deductionId
            self.deductionCategory = deductionCategory
            self.currentRecord = currentRecord
            self.standardAmount = standardAmount
            self.reducesSuperLiability = reducesSuperLiability
            self.reducesTaxLiability = reducesTaxLiability
            self.calculationType = calculationType
            self.percentage = percentage
            self.subjectToNic = subjectToNic
            self.subjectToTax = subjectToTax
            self.isReducedByBasicRate = isReducedByBasicRate
            self.applyToPensionCalculations = applyToPensionCalculations
            self.isCalculatingOnQualifyingEarnings = isCalculatingOnQualifyingEarnings
            self.isPension = isPension
        }
    }
}

extension Xero.Payroll.UK.Deduction.DeductionCategory {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CapitalContributions": .capitalContributions
            case "ChildCareVoucher": .childCareVoucher
            case "MakingGood": .makingGood
            case "PostgraduateLoanDeductions": .postgraduateLoanDeductions
            case "PrivateUsePayments": .privateUsePayments
            case "SalarySacrifice": .salarySacrifice
            case "StakeholderPension": .stakeholderPension
            case "StakeholderPensionPostTax": .stakeholderPensionPostTax
            case "StudentLoanDeductions": .studentLoanDeductions
            case "UkOther": .ukOther
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .capitalContributions: "CapitalContributions"
        case .childCareVoucher: "ChildCareVoucher"
        case .makingGood: "MakingGood"
        case .postgraduateLoanDeductions: "PostgraduateLoanDeductions"
        case .privateUsePayments: "PrivateUsePayments"
        case .salarySacrifice: "SalarySacrifice"
        case .stakeholderPension: "StakeholderPension"
        case .stakeholderPensionPostTax: "StakeholderPensionPostTax"
        case .studentLoanDeductions: "StudentLoanDeductions"
        case .ukOther: "UkOther"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.UK.Deduction.CalculationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FixedAmount": .fixedAmount
            case "PercentageOfGross": .percentageOfGross
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fixedAmount: "FixedAmount"
        case .percentageOfGross: "PercentageOfGross"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.UK.Deduction {
    public enum DeductionCategory: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case capitalContributions
        case childCareVoucher
        case makingGood
        case postgraduateLoanDeductions
        case privateUsePayments
        case salarySacrifice
        case stakeholderPension
        case stakeholderPensionPostTax
        case studentLoanDeductions
        case ukOther
        case other(String)
    }
}

extension Xero.Payroll.UK.Deduction {
    public enum CalculationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedAmount
        case percentageOfGross
        case other(String)
    }
}
