public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.UK {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Benefit: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var category: Xero.Payroll.UK.Benefit.Category
        @Named("liabilityAccountId")
        public var liabilityAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("expenseAccountId")
        public var expenseAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var percentage: Double
        @Named("calculationType")
        public var calculationType: Xero.Payroll.UK.Benefit.CalculationType
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("standardAmount")
        public var standardAmount: Double?
        @Named("currentRecord")
        public var currentRecord: Bool?
        @Named("subjectToNIC")
        public var subjectToNic: Bool?
        @Named("subjectToPension")
        public var subjectToPension: Bool?
        @Named("subjectToTax")
        public var subjectToTax: Bool?
        @Named("isCalculatingOnQualifyingEarnings")
        public var isCalculatingOnQualifyingEarnings: Bool?
        @Named("showBalanceToEmployee")
        public var showBalanceToEmployee: Bool?

        public init(
            name: String,
            category: Xero.Payroll.UK.Benefit.Category,
            liabilityAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            expenseAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            percentage: Double,
            calculationType: Xero.Payroll.UK.Benefit.CalculationType,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            standardAmount: Double? = nil,
            currentRecord: Bool? = nil,
            subjectToNic: Bool? = nil,
            subjectToPension: Bool? = nil,
            subjectToTax: Bool? = nil,
            isCalculatingOnQualifyingEarnings: Bool? = nil,
            showBalanceToEmployee: Bool? = nil
        ) {
            self.name = name
            self.category = category
            self.liabilityAccountId = liabilityAccountId
            self.expenseAccountId = expenseAccountId
            self.percentage = percentage
            self.calculationType = calculationType
            self.id = id
            self.standardAmount = standardAmount
            self.currentRecord = currentRecord
            self.subjectToNic = subjectToNic
            self.subjectToPension = subjectToPension
            self.subjectToTax = subjectToTax
            self.isCalculatingOnQualifyingEarnings = isCalculatingOnQualifyingEarnings
            self.showBalanceToEmployee = showBalanceToEmployee
        }
    }
}

extension Xero.Payroll.UK.Benefit.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "StakeholderPension": .stakeholderPension
            case "Other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stakeholderPension: "StakeholderPension"
        case .other: "Other"
        case .otherValue(let value): value
        }
    }
}

extension Xero.Payroll.UK.Benefit.CalculationType {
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

extension Xero.Payroll.UK.Benefit {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stakeholderPension
        case other
        case otherValue(String)
    }
}

extension Xero.Payroll.UK.Benefit {
    public enum CalculationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedAmount
        case percentageOfGross
        case other(String)
    }
}
