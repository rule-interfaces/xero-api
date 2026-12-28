public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.AU {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayrollCalendar: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String?
        @Named("CalendarType")
        public var calendarType: Xero.Payroll.AU.PayrollCalendar.CalendarType?
        @Named("StartDate")
        public var startDate: String?
        @Named("PaymentDate")
        public var paymentDate: String?
        @Named("PayrollCalendarID")
        public var payrollCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("UpdatedDateUTC")
        public var updatedDateUtc: String?
        @Named("ReferenceDate")
        public var referenceDate: String?
        @Named("ValidationErrors")
        public var validationErrors: [Xero.Payroll.AU.ValidationError]?

        public init(
            name: String? = nil,
            calendarType: Xero.Payroll.AU.PayrollCalendar.CalendarType? = nil,
            startDate: String? = nil,
            paymentDate: String? = nil,
            payrollCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            updatedDateUtc: String? = nil,
            referenceDate: String? = nil,
            validationErrors: [Xero.Payroll.AU.ValidationError]? = nil
        ) {
            self.name = name
            self.calendarType = calendarType
            self.startDate = startDate
            self.paymentDate = paymentDate
            self.payrollCalendarId = payrollCalendarId
            self.updatedDateUtc = updatedDateUtc
            self.referenceDate = referenceDate
            self.validationErrors = validationErrors
        }
    }
}

extension Xero.Payroll.AU.PayrollCalendar.CalendarType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "WEEKLY": .weekly
            case "FORTNIGHTLY": .fortnightly
            case "FOURWEEKLY": .fourweekly
            case "MONTHLY": .monthly
            case "TWICEMONTHLY": .twicemonthly
            case "QUARTERLY": .quarterly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .weekly: "WEEKLY"
        case .fortnightly: "FORTNIGHTLY"
        case .fourweekly: "FOURWEEKLY"
        case .monthly: "MONTHLY"
        case .twicemonthly: "TWICEMONTHLY"
        case .quarterly: "QUARTERLY"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.AU.PayrollCalendar {
    public enum CalendarType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case weekly
        case fortnightly
        case fourweekly
        case monthly
        case twicemonthly
        case quarterly
        case other(String)
    }
}
