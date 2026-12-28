public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LeavePeriod: Hashable, Sendable, JSON.Coded {
        @Named("periodStartDate")
        public var periodStartDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("periodEndDate")
        public var periodEndDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("numberOfUnits")
        public var numberOfUnits: Double?
        @Named("numberOfUnitsTaken")
        public var numberOfUnitsTaken: Double?
        @Named("typeOfUnits")
        public var typeOfUnits: String?
        @Named("typeOfUnitsTaken")
        public var typeOfUnitsTaken: String?
        @Named("periodStatus")
        public var periodStatus: Xero.Payroll.NZ.LeavePeriod.PeriodStatus?

        public init(
            periodStartDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            periodEndDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            numberOfUnits: Double? = nil,
            numberOfUnitsTaken: Double? = nil,
            typeOfUnits: String? = nil,
            typeOfUnitsTaken: String? = nil,
            periodStatus: Xero.Payroll.NZ.LeavePeriod.PeriodStatus? = nil
        ) {
            self.periodStartDate = periodStartDate
            self.periodEndDate = periodEndDate
            self.numberOfUnits = numberOfUnits
            self.numberOfUnitsTaken = numberOfUnitsTaken
            self.typeOfUnits = typeOfUnits
            self.typeOfUnitsTaken = typeOfUnitsTaken
            self.periodStatus = periodStatus
        }
    }
}

extension Xero.Payroll.NZ.LeavePeriod.PeriodStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Approved": .approved
            case "Completed": .completed
            case "Estimated": .estimated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "Approved"
        case .completed: "Completed"
        case .estimated: "Estimated"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.NZ.LeavePeriod {
    public enum PeriodStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case completed
        case estimated
        case other(String)
    }
}
