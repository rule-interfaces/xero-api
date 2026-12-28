public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.AU {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeductionLine: Hashable, Sendable, JSON.Coded {
        @Named("DeductionTypeID")
        public var deductionTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("CalculationType")
        public var calculationType: Xero.Payroll.AU.DeductionLine.CalculationType?
        @Named("Amount")
        public var amount: Double?
        @Named("Percentage")
        public var percentage: Double?
        @Named("NumberOfUnits")
        public var numberOfUnits: Double?

        public init(
            deductionTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            calculationType: Xero.Payroll.AU.DeductionLine.CalculationType? = nil,
            amount: Double? = nil,
            percentage: Double? = nil,
            numberOfUnits: Double? = nil
        ) {
            self.deductionTypeId = deductionTypeId
            self.calculationType = calculationType
            self.amount = amount
            self.percentage = percentage
            self.numberOfUnits = numberOfUnits
        }
    }
}

extension Xero.Payroll.AU.DeductionLine.CalculationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FIXEDAMOUNT": .fixedamount
            case "PRETAX": .pretax
            case "POSTTAX": .posttax
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fixedamount: "FIXEDAMOUNT"
        case .pretax: "PRETAX"
        case .posttax: "POSTTAX"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.AU.DeductionLine {
    public enum CalculationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedamount
        case pretax
        case posttax
        case other(String)
    }
}
