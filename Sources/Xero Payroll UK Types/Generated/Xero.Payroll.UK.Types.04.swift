public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Xero.Payroll.UK {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LeavePeriod: Hashable, Sendable, JSON.Coded {
        @Named("periodStartDate")
        public var periodStartDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("periodEndDate")
        public var periodEndDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("numberOfUnits")
        public var numberOfUnits: Double?
        @Named("periodStatus")
        public var periodStatus: Xero.Payroll.UK.LeavePeriod.PeriodStatus?

        public init(
            periodStartDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            periodEndDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            numberOfUnits: Double? = nil,
            periodStatus: Xero.Payroll.UK.LeavePeriod.PeriodStatus? = nil
        ) {
            self.periodStartDate = periodStartDate
            self.periodEndDate = periodEndDate
            self.numberOfUnits = numberOfUnits
            self.periodStatus = periodStatus
        }
    }
}

extension Xero.Payroll.UK.LeavePeriod.PeriodStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Approved": .approved
            case "Completed": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "Approved"
        case .completed: "Completed"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.UK.LeavePeriod {
    public enum PeriodStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case completed
        case other(String)
    }
}
