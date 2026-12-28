public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.AU {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SuperannuationLine: Hashable, Sendable, JSON.Coded {
        @Named("SuperMembershipID")
        public var superMembershipId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("ContributionType")
        public var contributionType: Xero.Payroll.AU.SuperannuationLine.ContributionType?
        @Named("CalculationType")
        public var calculationType: Xero.Payroll.AU.SuperannuationLine.CalculationType?
        @Named("MinimumMonthlyEarnings")
        public var minimumMonthlyEarnings: Double?
        @Named("ExpenseAccountCode")
        public var expenseAccountCode: String?
        @Named("LiabilityAccountCode")
        public var liabilityAccountCode: String?
        @Named("PaymentDateForThisPeriod")
        public var paymentDateForThisPeriod: String?
        @Named("Percentage")
        public var percentage: Double?
        @Named("Amount")
        public var amount: Double?

        public init(
            superMembershipId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            contributionType: Xero.Payroll.AU.SuperannuationLine.ContributionType? = nil,
            calculationType: Xero.Payroll.AU.SuperannuationLine.CalculationType? = nil,
            minimumMonthlyEarnings: Double? = nil,
            expenseAccountCode: String? = nil,
            liabilityAccountCode: String? = nil,
            paymentDateForThisPeriod: String? = nil,
            percentage: Double? = nil,
            amount: Double? = nil
        ) {
            self.superMembershipId = superMembershipId
            self.contributionType = contributionType
            self.calculationType = calculationType
            self.minimumMonthlyEarnings = minimumMonthlyEarnings
            self.expenseAccountCode = expenseAccountCode
            self.liabilityAccountCode = liabilityAccountCode
            self.paymentDateForThisPeriod = paymentDateForThisPeriod
            self.percentage = percentage
            self.amount = amount
        }
    }
}

extension Xero.Payroll.AU.SuperannuationLine.ContributionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SGC": .sgc
            case "SALARYSACRIFICE": .salarysacrifice
            case "EMPLOYERADDITIONAL": .employeradditional
            case "EMPLOYEE": .employee
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sgc: "SGC"
        case .salarysacrifice: "SALARYSACRIFICE"
        case .employeradditional: "EMPLOYERADDITIONAL"
        case .employee: "EMPLOYEE"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.AU.SuperannuationLine.CalculationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FIXEDAMOUNT": .fixedamount
            case "PERCENTAGEOFEARNINGS": .percentageofearnings
            case "STATUTORY": .statutory
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fixedamount: "FIXEDAMOUNT"
        case .percentageofearnings: "PERCENTAGEOFEARNINGS"
        case .statutory: "STATUTORY"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.AU.SuperannuationLine {
    public enum ContributionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sgc
        case salarysacrifice
        case employeradditional
        case employee
        case other(String)
    }
}

extension Xero.Payroll.AU.SuperannuationLine {
    public enum CalculationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedamount
        case percentageofearnings
        case statutory
        case other(String)
    }
}
