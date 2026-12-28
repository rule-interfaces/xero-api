public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Benefit: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var category: Xero.Payroll.NZ.Benefit.Category
        @Named("liabilityAccountId")
        public var liabilityAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("expenseAccountId")
        public var expenseAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("calculationTypeNZ")
        public var calculationTypeNz: Xero.Payroll.NZ.Benefit.CalculationTypeNZ?
        @Named("standardAmount")
        public var standardAmount: Double?
        public var percentage: Double?
        @Named("companyMax")
        public var companyMax: Double?
        @Named("currentRecord")
        public var currentRecord: Bool?

        public init(
            name: String,
            category: Xero.Payroll.NZ.Benefit.Category,
            liabilityAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            expenseAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            calculationTypeNz: Xero.Payroll.NZ.Benefit.CalculationTypeNZ? = nil,
            standardAmount: Double? = nil,
            percentage: Double? = nil,
            companyMax: Double? = nil,
            currentRecord: Bool? = nil
        ) {
            self.name = name
            self.category = category
            self.liabilityAccountId = liabilityAccountId
            self.expenseAccountId = expenseAccountId
            self.id = id
            self.calculationTypeNz = calculationTypeNz
            self.standardAmount = standardAmount
            self.percentage = percentage
            self.companyMax = companyMax
            self.currentRecord = currentRecord
        }
    }
}

extension Xero.Payroll.NZ.Benefit.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "KiwiSaver": .kiwiSaver
            case "ComplyingFund": .complyingFund
            case "Other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .kiwiSaver: "KiwiSaver"
        case .complyingFund: "ComplyingFund"
        case .other: "Other"
        case .otherValue(let value): value
        }
    }
}

extension Xero.Payroll.NZ.Benefit.CalculationTypeNZ {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FixedAmount": .fixedAmount
            case "PercentageOfTaxableEarnings": .percentageOfTaxableEarnings
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fixedAmount: "FixedAmount"
        case .percentageOfTaxableEarnings: "PercentageOfTaxableEarnings"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.NZ.Benefit {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case kiwiSaver
        case complyingFund
        case other
        case otherValue(String)
    }
}

extension Xero.Payroll.NZ.Benefit {
    public enum CalculationTypeNZ: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedAmount
        case percentageOfTaxableEarnings
        case other(String)
    }
}
