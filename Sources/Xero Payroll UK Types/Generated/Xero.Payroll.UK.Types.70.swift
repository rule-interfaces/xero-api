public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.UK {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EarningsRate: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("earningsType")
        public var earningsType: Xero.Payroll.UK.EarningsRate.EarningsType
        @Named("rateType")
        public var rateType: Xero.Payroll.UK.EarningsRate.RateType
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
            earningsType: Xero.Payroll.UK.EarningsRate.EarningsType,
            rateType: Xero.Payroll.UK.EarningsRate.RateType,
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

extension Xero.Payroll.UK.EarningsRate.EarningsType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Allowance": .allowance
            case "BackPay": .backPay
            case "Bonus": .bonus
            case "Commission": .commission
            case "LumpSum": .lumpSum
            case "OtherEarnings": .otherEarnings
            case "OvertimeEarnings": .overtimeEarnings
            case "RegularEarnings": .regularEarnings
            case "StatutoryAdoptionPay": .statutoryAdoptionPay
            case "StatutoryAdoptionPayNonPensionable": .statutoryAdoptionPayNonPensionable
            case "StatutoryBereavementPay": .statutoryBereavementPay
            case "StatutoryMaternityPay": .statutoryMaternityPay
            case "StatutoryMaternityPayNonPensionable": .statutoryMaternityPayNonPensionable
            case "StatutoryPaternityPay": .statutoryPaternityPay
            case "StatutoryPaternityPayNonPensionable": .statutoryPaternityPayNonPensionable
            case "StatutoryParentalBereavementPayNonPensionable": .statutoryParentalBereavementPayNonPensionable
            case "StatutorySharedParentalPay": .statutorySharedParentalPay
            case "StatutorySharedParentalPayNonPensionable": .statutorySharedParentalPayNonPensionable
            case "StatutorySickPay": .statutorySickPay
            case "StatutorySickPayNonPensionable": .statutorySickPayNonPensionable
            case "TipsNonDirect": .tipsNonDirect
            case "TipsDirect": .tipsDirect
            case "TerminationPay": .terminationPay
            case "StatutoryNeonatalCarePay": .statutoryNeonatalCarePay
            case "StatutoryNeonatalCarePayNonPensionable": .statutoryNeonatalCarePayNonPensionable
            case "StatutoryBereavementPayNorthernIreland": .statutoryBereavementPayNorthernIreland
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allowance: "Allowance"
        case .backPay: "BackPay"
        case .bonus: "Bonus"
        case .commission: "Commission"
        case .lumpSum: "LumpSum"
        case .otherEarnings: "OtherEarnings"
        case .overtimeEarnings: "OvertimeEarnings"
        case .regularEarnings: "RegularEarnings"
        case .statutoryAdoptionPay: "StatutoryAdoptionPay"
        case .statutoryAdoptionPayNonPensionable: "StatutoryAdoptionPayNonPensionable"
        case .statutoryBereavementPay: "StatutoryBereavementPay"
        case .statutoryMaternityPay: "StatutoryMaternityPay"
        case .statutoryMaternityPayNonPensionable: "StatutoryMaternityPayNonPensionable"
        case .statutoryPaternityPay: "StatutoryPaternityPay"
        case .statutoryPaternityPayNonPensionable: "StatutoryPaternityPayNonPensionable"
        case .statutoryParentalBereavementPayNonPensionable: "StatutoryParentalBereavementPayNonPensionable"
        case .statutorySharedParentalPay: "StatutorySharedParentalPay"
        case .statutorySharedParentalPayNonPensionable: "StatutorySharedParentalPayNonPensionable"
        case .statutorySickPay: "StatutorySickPay"
        case .statutorySickPayNonPensionable: "StatutorySickPayNonPensionable"
        case .tipsNonDirect: "TipsNonDirect"
        case .tipsDirect: "TipsDirect"
        case .terminationPay: "TerminationPay"
        case .statutoryNeonatalCarePay: "StatutoryNeonatalCarePay"
        case .statutoryNeonatalCarePayNonPensionable: "StatutoryNeonatalCarePayNonPensionable"
        case .statutoryBereavementPayNorthernIreland: "StatutoryBereavementPayNorthernIreland"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.UK.EarningsRate.RateType {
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

extension Xero.Payroll.UK.EarningsRate {
    public enum EarningsType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowance
        case backPay
        case bonus
        case commission
        case lumpSum
        case otherEarnings
        case overtimeEarnings
        case regularEarnings
        case statutoryAdoptionPay
        case statutoryAdoptionPayNonPensionable
        case statutoryBereavementPay
        case statutoryMaternityPay
        case statutoryMaternityPayNonPensionable
        case statutoryPaternityPay
        case statutoryPaternityPayNonPensionable
        case statutoryParentalBereavementPayNonPensionable
        case statutorySharedParentalPay
        case statutorySharedParentalPayNonPensionable
        case statutorySickPay
        case statutorySickPayNonPensionable
        case tipsNonDirect
        case tipsDirect
        case terminationPay
        case statutoryNeonatalCarePay
        case statutoryNeonatalCarePayNonPensionable
        case statutoryBereavementPayNorthernIreland
        case other(String)
    }
}

extension Xero.Payroll.UK.EarningsRate {
    public enum RateType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ratePerUnit
        case multipleOfOrdinaryEarningsRate
        case fixedAmount
        case other(String)
    }
}
