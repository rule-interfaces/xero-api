public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EarningsRate: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("earningsType")
        public var earningsType: Xero.Payroll.NZ.EarningsRate.EarningsType
        @Named("rateType")
        public var rateType: Xero.Payroll.NZ.EarningsRate.RateType
        @Named("typeOfUnits")
        public var typeOfUnits: String
        @Named("expenseAccountID")
        public var expenseAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("earningsRateID")
        public var earningsRateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("currentRecord")
        public var currentRecord: Bool?
        @Named("ratePerUnit")
        public var ratePerUnit: Double?
        @Named("multipleOfOrdinaryEarningsRate")
        public var multipleOfOrdinaryEarningsRate: Double?
        @Named("fixedAmount")
        public var fixedAmount: Double?

        public init(
            name: String,
            earningsType: Xero.Payroll.NZ.EarningsRate.EarningsType,
            rateType: Xero.Payroll.NZ.EarningsRate.RateType,
            typeOfUnits: String,
            expenseAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            earningsRateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            currentRecord: Bool? = nil,
            ratePerUnit: Double? = nil,
            multipleOfOrdinaryEarningsRate: Double? = nil,
            fixedAmount: Double? = nil
        ) {
            self.name = name
            self.earningsType = earningsType
            self.rateType = rateType
            self.typeOfUnits = typeOfUnits
            self.expenseAccountId = expenseAccountId
            self.earningsRateId = earningsRateId
            self.currentRecord = currentRecord
            self.ratePerUnit = ratePerUnit
            self.multipleOfOrdinaryEarningsRate = multipleOfOrdinaryEarningsRate
            self.fixedAmount = fixedAmount
        }
    }
}

extension Xero.Payroll.NZ.EarningsRate.EarningsType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Allowance": .allowance
            case "Backpay": .backpay
            case "Bonus": .bonus
            case "Commission": .commission
            case "DiscretionaryPayments": .discretionaryPayments
            case "HolidayPay": .holidayPay
            case "LumpSum": .lumpSum
            case "OtherEarnings": .otherEarnings
            case "OtherGrossEarnings": .otherGrossEarnings
            case "OvertimeEarnings": .overtimeEarnings
            case "RegularEarnings": .regularEarnings
            case "SalarySacrificeForKiwiSaver": .salarySacrificeForKiwiSaver
            case "Tips(Direct)": .tipsDirect
            case "Tips(Non-Direct)": .tipsNonDirect
            case "WithholdingIncome": .withholdingIncome
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allowance: "Allowance"
        case .backpay: "Backpay"
        case .bonus: "Bonus"
        case .commission: "Commission"
        case .discretionaryPayments: "DiscretionaryPayments"
        case .holidayPay: "HolidayPay"
        case .lumpSum: "LumpSum"
        case .otherEarnings: "OtherEarnings"
        case .otherGrossEarnings: "OtherGrossEarnings"
        case .overtimeEarnings: "OvertimeEarnings"
        case .regularEarnings: "RegularEarnings"
        case .salarySacrificeForKiwiSaver: "SalarySacrificeForKiwiSaver"
        case .tipsDirect: "Tips(Direct)"
        case .tipsNonDirect: "Tips(Non-Direct)"
        case .withholdingIncome: "WithholdingIncome"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.NZ.EarningsRate.RateType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RatePerUnit": .ratePerUnit
            case "MultipleOfOrdinaryEarningsRate": .multipleOfOrdinaryEarningsRate
            case "FixedAmount": .fixedAmount
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ratePerUnit: "RatePerUnit"
        case .multipleOfOrdinaryEarningsRate: "MultipleOfOrdinaryEarningsRate"
        case .fixedAmount: "FixedAmount"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.NZ.EarningsRate {
    public enum EarningsType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowance
        case backpay
        case bonus
        case commission
        case discretionaryPayments
        case holidayPay
        case lumpSum
        case otherEarnings
        case otherGrossEarnings
        case overtimeEarnings
        case regularEarnings
        case salarySacrificeForKiwiSaver
        case tipsDirect
        case tipsNonDirect
        case withholdingIncome
        case other(String)
    }
}

extension Xero.Payroll.NZ.EarningsRate {
    public enum RateType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ratePerUnit
        case multipleOfOrdinaryEarningsRate
        case fixedAmount
        case other(String)
    }
}
