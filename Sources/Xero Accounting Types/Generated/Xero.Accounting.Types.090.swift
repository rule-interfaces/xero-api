import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Schedule: Hashable, Sendable, JSON.Coded {
        @Named("Period")
        public var period: Int64?
        @Named("Unit")
        public var unit: Xero.Accounting.Schedule.Unit?
        @Named("DueDate")
        public var dueDate: Int64?
        @Named("DueDateType")
        public var dueDateType: Xero.Accounting.Schedule.DueDateType?
        @Named("StartDate")
        public var startDate: String?
        @Named("NextScheduledDate")
        public var nextScheduledDate: String?
        @Named("EndDate")
        public var endDate: String?

        public init(
            period: Int64? = nil,
            unit: Xero.Accounting.Schedule.Unit? = nil,
            dueDate: Int64? = nil,
            dueDateType: Xero.Accounting.Schedule.DueDateType? = nil,
            startDate: String? = nil,
            nextScheduledDate: String? = nil,
            endDate: String? = nil
        ) {
            self.period = period
            self.unit = unit
            self.dueDate = dueDate
            self.dueDateType = dueDateType
            self.startDate = startDate
            self.nextScheduledDate = nextScheduledDate
            self.endDate = endDate
        }
    }
}

extension Xero.Accounting.Schedule.Unit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "WEEKLY": .weekly
            case "MONTHLY": .monthly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .weekly: "WEEKLY"
        case .monthly: "MONTHLY"
        case .other(let value): value
        }
    }
}

extension Xero.Accounting.Schedule.DueDateType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DAYSAFTERBILLDATE": .daysafterbilldate
            case "DAYSAFTERBILLMONTH": .daysafterbillmonth
            case "DAYSAFTERINVOICEDATE": .daysafterinvoicedate
            case "DAYSAFTERINVOICEMONTH": .daysafterinvoicemonth
            case "OFCURRENTMONTH": .ofcurrentmonth
            case "OFFOLLOWINGMONTH": .offollowingmonth
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .daysafterbilldate: "DAYSAFTERBILLDATE"
        case .daysafterbillmonth: "DAYSAFTERBILLMONTH"
        case .daysafterinvoicedate: "DAYSAFTERINVOICEDATE"
        case .daysafterinvoicemonth: "DAYSAFTERINVOICEMONTH"
        case .ofcurrentmonth: "OFCURRENTMONTH"
        case .offollowingmonth: "OFFOLLOWINGMONTH"
        case .other(let value): value
        }
    }
}

extension Xero.Accounting.Schedule {
    public enum Unit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case weekly
        case monthly
        case other(String)
    }
}

extension Xero.Accounting.Schedule {
    public enum DueDateType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daysafterbilldate
        case daysafterbillmonth
        case daysafterinvoicedate
        case daysafterinvoicemonth
        case ofcurrentmonth
        case offollowingmonth
        case other(String)
    }
}
