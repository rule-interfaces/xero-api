public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.UK {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayRunCalendar: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("calendarType")
        public var calendarType: Xero.Payroll.UK.PayRunCalendar.CalendarType
        @Named("periodStartDate")
        public var periodStartDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("paymentDate")
        public var paymentDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("payrollCalendarID")
        public var payrollCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("periodEndDate")
        public var periodEndDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("updatedDateUTC")
        public var updatedDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            name: String,
            calendarType: Xero.Payroll.UK.PayRunCalendar.CalendarType,
            periodStartDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            paymentDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            payrollCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            periodEndDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            updatedDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.name = name
            self.calendarType = calendarType
            self.periodStartDate = periodStartDate
            self.paymentDate = paymentDate
            self.payrollCalendarId = payrollCalendarId
            self.periodEndDate = periodEndDate
            self.updatedDateUtc = updatedDateUtc
        }
    }
}

extension Xero.Payroll.UK.PayRunCalendar.CalendarType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Weekly": .weekly
            case "Fortnightly": .fortnightly
            case "FourWeekly": .fourWeekly
            case "Monthly": .monthly
            case "Annual": .annual
            case "Quarterly": .quarterly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .weekly: "Weekly"
        case .fortnightly: "Fortnightly"
        case .fourWeekly: "FourWeekly"
        case .monthly: "Monthly"
        case .annual: "Annual"
        case .quarterly: "Quarterly"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.UK.PayRunCalendar {
    public enum CalendarType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case weekly
        case fortnightly
        case fourWeekly
        case monthly
        case annual
        case quarterly
        case other(String)
    }
}
