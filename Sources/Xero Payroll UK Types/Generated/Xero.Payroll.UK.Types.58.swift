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
    public struct EmployeeLeaveType: Hashable, Sendable, JSON.Coded {
        @Named("leaveTypeID")
        public var leaveTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("scheduleOfAccrual")
        public var scheduleOfAccrual: Xero.Payroll.UK.EmployeeLeaveType.ScheduleOfAccrual
        @Named("hoursAccruedAnnually")
        public var hoursAccruedAnnually: Double?
        @Named("maximumToAccrue")
        public var maximumToAccrue: Double?
        @Named("openingBalance")
        public var openingBalance: Double?
        @Named("rateAccruedHourly")
        public var rateAccruedHourly: Double?
        @Named("scheduleOfAccrualDate")
        public var scheduleOfAccrualDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(
            leaveTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            scheduleOfAccrual: Xero.Payroll.UK.EmployeeLeaveType.ScheduleOfAccrual,
            hoursAccruedAnnually: Double? = nil,
            maximumToAccrue: Double? = nil,
            openingBalance: Double? = nil,
            rateAccruedHourly: Double? = nil,
            scheduleOfAccrualDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
        ) {
            self.leaveTypeId = leaveTypeId
            self.scheduleOfAccrual = scheduleOfAccrual
            self.hoursAccruedAnnually = hoursAccruedAnnually
            self.maximumToAccrue = maximumToAccrue
            self.openingBalance = openingBalance
            self.rateAccruedHourly = rateAccruedHourly
            self.scheduleOfAccrualDate = scheduleOfAccrualDate
        }
    }
}

extension Xero.Payroll.UK.EmployeeLeaveType.ScheduleOfAccrual {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BeginningOfCalendarYear": .beginningOfCalendarYear
            case "OnAnniversaryDate": .onAnniversaryDate
            case "EachPayPeriod": .eachPayPeriod
            case "OnHourWorked": .onHourWorked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .beginningOfCalendarYear: "BeginningOfCalendarYear"
        case .onAnniversaryDate: "OnAnniversaryDate"
        case .eachPayPeriod: "EachPayPeriod"
        case .onHourWorked: "OnHourWorked"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.UK.EmployeeLeaveType {
    public enum ScheduleOfAccrual: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case beginningOfCalendarYear
        case onAnniversaryDate
        case eachPayPeriod
        case onHourWorked
        case other(String)
    }
}
