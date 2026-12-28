import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Bill: Hashable, Sendable, JSON.Coded {
        @Named("Day")
        public var day: Int64?
        @Named("Type")
        public var type: Xero.Accounting.Bill.TypeValue?

        public init(day: Int64? = nil, type: Xero.Accounting.Bill.TypeValue? = nil) {
            self.day = day
            self.type = type
        }
    }
}

extension Xero.Accounting.Bill.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DAYSAFTERBILLDATE": .daysafterbilldate
            case "DAYSAFTERBILLMONTH": .daysafterbillmonth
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
        case .ofcurrentmonth: "OFCURRENTMONTH"
        case .offollowingmonth: "OFFOLLOWINGMONTH"
        case .other(let value): value
        }
    }
}

extension Xero.Accounting.Bill {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daysafterbilldate
        case daysafterbillmonth
        case ofcurrentmonth
        case offollowingmonth
        case other(String)
    }
}
