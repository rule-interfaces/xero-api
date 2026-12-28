public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayRun: Hashable, Sendable, JSON.Coded {
        @Named("payRunID")
        public var payRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("payrollCalendarID")
        public var payrollCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("periodStartDate")
        public var periodStartDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("periodEndDate")
        public var periodEndDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("paymentDate")
        public var paymentDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("totalCost")
        public var totalCost: Double?
        @Named("totalPay")
        public var totalPay: Double?
        @Named("payRunStatus")
        public var payRunStatus: Xero.Payroll.NZ.PayRun.PayRunStatus?
        @Named("payRunType")
        public var payRunType: Xero.Payroll.NZ.PayRun.PayRunType?
        @Named("calendarType")
        public var calendarType: Xero.Payroll.NZ.PayRun.CalendarType?
        @Named("postedDateTime")
        public var postedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("paySlips")
        public var paySlips: [Xero.Payroll.NZ.PaySlip]?

        public init(
            payRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            payrollCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            periodStartDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            periodEndDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            paymentDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            totalCost: Double? = nil,
            totalPay: Double? = nil,
            payRunStatus: Xero.Payroll.NZ.PayRun.PayRunStatus? = nil,
            payRunType: Xero.Payroll.NZ.PayRun.PayRunType? = nil,
            calendarType: Xero.Payroll.NZ.PayRun.CalendarType? = nil,
            postedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            paySlips: [Xero.Payroll.NZ.PaySlip]? = nil
        ) {
            self.payRunId = payRunId
            self.payrollCalendarId = payrollCalendarId
            self.periodStartDate = periodStartDate
            self.periodEndDate = periodEndDate
            self.paymentDate = paymentDate
            self.totalCost = totalCost
            self.totalPay = totalPay
            self.payRunStatus = payRunStatus
            self.payRunType = payRunType
            self.calendarType = calendarType
            self.postedDateTime = postedDateTime
            self.paySlips = paySlips
        }
    }
}

extension Xero.Payroll.NZ.PayRun.PayRunStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Draft": .draft
            case "Posted": .posted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "Draft"
        case .posted: "Posted"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.NZ.PayRun.PayRunType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Scheduled": .scheduled
            case "Unscheduled": .unscheduled
            case "EarlierYearUpdate": .earlierYearUpdate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .scheduled: "Scheduled"
        case .unscheduled: "Unscheduled"
        case .earlierYearUpdate: "EarlierYearUpdate"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.NZ.PayRun.CalendarType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Weekly": .weekly
            case "Fortnightly": .fortnightly
            case "FourWeekly": .fourWeekly
            case "Monthly": .monthly
            case "Annual": .annual
            case "Quarterly": .quarterly
            case "TwiceMonthly": .twiceMonthly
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
        case .twiceMonthly: "TwiceMonthly"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.NZ.PayRun {
    public enum PayRunStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case posted
        case other(String)
    }
}

extension Xero.Payroll.NZ.PayRun {
    public enum PayRunType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scheduled
        case unscheduled
        case earlierYearUpdate
        case other(String)
    }
}

extension Xero.Payroll.NZ.PayRun {
    public enum CalendarType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case weekly
        case fortnightly
        case fourWeekly
        case monthly
        case annual
        case quarterly
        case twiceMonthly
        case other(String)
    }
}
