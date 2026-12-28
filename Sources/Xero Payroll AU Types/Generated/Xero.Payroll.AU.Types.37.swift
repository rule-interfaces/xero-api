public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.AU {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LeaveEarningsLine: Hashable, Sendable, JSON.Coded {
        @Named("EarningsRateID")
        public var earningsRateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("RatePerUnit")
        public var ratePerUnit: Double?
        @Named("NumberOfUnits")
        public var numberOfUnits: Double?
        @Named("PayOutType")
        public var payOutType: Xero.Payroll.AU.LeaveEarningsLine.PayOutType?

        public init(
            earningsRateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            ratePerUnit: Double? = nil,
            numberOfUnits: Double? = nil,
            payOutType: Xero.Payroll.AU.LeaveEarningsLine.PayOutType? = nil
        ) {
            self.earningsRateId = earningsRateId
            self.ratePerUnit = ratePerUnit
            self.numberOfUnits = numberOfUnits
            self.payOutType = payOutType
        }
    }
}

extension Xero.Payroll.AU.LeaveEarningsLine.PayOutType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DEFAULT": .`default`
            case "CASHED_OUT": .cashedOut
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "DEFAULT"
        case .cashedOut: "CASHED_OUT"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.AU.LeaveEarningsLine {
    public enum PayOutType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case cashedOut
        case other(String)
    }
}
