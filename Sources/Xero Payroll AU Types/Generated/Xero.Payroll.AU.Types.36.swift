public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.AU {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EarningsLine: Hashable, Sendable, JSON.Coded {
        @Named("EarningsRateID")
        public var earningsRateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("CalculationType")
        public var calculationType: Xero.Payroll.AU.EarningsLine.CalculationType?
        @Named("AnnualSalary")
        public var annualSalary: Double?
        @Named("NumberOfUnitsPerWeek")
        public var numberOfUnitsPerWeek: Double?
        @Named("RatePerUnit")
        public var ratePerUnit: Double?
        @Named("NormalNumberOfUnits")
        public var normalNumberOfUnits: Double?
        @Named("Amount")
        public var amount: Double?
        @Named("NumberOfUnits")
        public var numberOfUnits: Double?
        @Named("FixedAmount")
        public var fixedAmount: Double?

        public init(
            earningsRateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            calculationType: Xero.Payroll.AU.EarningsLine.CalculationType? = nil,
            annualSalary: Double? = nil,
            numberOfUnitsPerWeek: Double? = nil,
            ratePerUnit: Double? = nil,
            normalNumberOfUnits: Double? = nil,
            amount: Double? = nil,
            numberOfUnits: Double? = nil,
            fixedAmount: Double? = nil
        ) {
            self.earningsRateId = earningsRateId
            self.calculationType = calculationType
            self.annualSalary = annualSalary
            self.numberOfUnitsPerWeek = numberOfUnitsPerWeek
            self.ratePerUnit = ratePerUnit
            self.normalNumberOfUnits = normalNumberOfUnits
            self.amount = amount
            self.numberOfUnits = numberOfUnits
            self.fixedAmount = fixedAmount
        }
    }
}

extension Xero.Payroll.AU.EarningsLine.CalculationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "USEEARNINGSRATE": .useearningsrate
            case "ENTEREARNINGSRATE": .enterearningsrate
            case "ANNUALSALARY": .annualsalary
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .useearningsrate: "USEEARNINGSRATE"
        case .enterearningsrate: "ENTEREARNINGSRATE"
        case .annualsalary: "ANNUALSALARY"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.AU.EarningsLine {
    public enum CalculationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case useearningsrate
        case enterearningsrate
        case annualsalary
        case other(String)
    }
}
