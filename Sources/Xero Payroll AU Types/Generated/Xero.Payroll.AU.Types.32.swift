import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.AU {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LeavePeriod: Hashable, Sendable, JSON.Coded {
        @Named("NumberOfUnits")
        public var numberOfUnits: Double?
        @Named("PayPeriodEndDate")
        public var payPeriodEndDate: String?
        @Named("PayPeriodStartDate")
        public var payPeriodStartDate: String?
        @Named("LeavePeriodStatus")
        public var leavePeriodStatus: Xero.Payroll.AU.LeavePeriod.LeavePeriodStatus?

        public init(numberOfUnits: Double? = nil, payPeriodEndDate: String? = nil, payPeriodStartDate: String? = nil, leavePeriodStatus: Xero.Payroll.AU.LeavePeriod.LeavePeriodStatus? = nil) {
            self.numberOfUnits = numberOfUnits
            self.payPeriodEndDate = payPeriodEndDate
            self.payPeriodStartDate = payPeriodStartDate
            self.leavePeriodStatus = leavePeriodStatus
        }
    }
}

extension Xero.Payroll.AU.LeavePeriod.LeavePeriodStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SCHEDULED": .scheduled
            case "PROCESSED": .processed
            case "REQUESTED": .requested
            case "REJECTED": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .scheduled: "SCHEDULED"
        case .processed: "PROCESSED"
        case .requested: "REQUESTED"
        case .rejected: "REJECTED"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.AU.LeavePeriod {
    public enum LeavePeriodStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scheduled
        case processed
        case requested
        case rejected
        case other(String)
    }
}
