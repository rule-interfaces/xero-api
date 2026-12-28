public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.AU.V2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Timesheet: Hashable, Sendable, JSON.Coded {
        @Named("payrollCalendarID")
        public var payrollCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("employeeID")
        public var employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("endDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("timesheetID")
        public var timesheetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var status: Xero.Payroll.AU.V2.Timesheet.Status?
        @Named("totalHours")
        public var totalHours: Double?
        @Named("updatedDateUTC")
        public var updatedDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("timesheetLines")
        public var timesheetLines: [Xero.Payroll.AU.V2.TimesheetLine]?

        public init(
            payrollCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            timesheetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            status: Xero.Payroll.AU.V2.Timesheet.Status? = nil,
            totalHours: Double? = nil,
            updatedDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            timesheetLines: [Xero.Payroll.AU.V2.TimesheetLine]? = nil
        ) {
            self.payrollCalendarId = payrollCalendarId
            self.employeeId = employeeId
            self.startDate = startDate
            self.endDate = endDate
            self.timesheetId = timesheetId
            self.status = status
            self.totalHours = totalHours
            self.updatedDateUtc = updatedDateUtc
            self.timesheetLines = timesheetLines
        }
    }
}

extension Xero.Payroll.AU.V2.Timesheet.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Draft": .draft
            case "Approved": .approved
            case "Completed": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "Draft"
        case .approved: "Approved"
        case .completed: "Completed"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.AU.V2.Timesheet {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case approved
        case completed
        case other(String)
    }
}
