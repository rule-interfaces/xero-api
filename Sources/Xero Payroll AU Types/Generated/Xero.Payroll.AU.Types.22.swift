public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.AU {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Timesheet: Hashable, Sendable, JSON.Coded {
        @Named("EmployeeID")
        public var employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("StartDate")
        public var startDate: String
        @Named("EndDate")
        public var endDate: String
        @Named("Status")
        public var status: Xero.Payroll.AU.Timesheet.Status?
        @Named("Hours")
        public var hours: Double?
        @Named("TimesheetID")
        public var timesheetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("TimesheetLines")
        public var timesheetLines: [Xero.Payroll.AU.TimesheetLine]?
        @Named("UpdatedDateUTC")
        public var updatedDateUtc: String?
        @Named("ValidationErrors")
        public var validationErrors: [Xero.Payroll.AU.ValidationError]?

        public init(
            employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            startDate: String,
            endDate: String,
            status: Xero.Payroll.AU.Timesheet.Status? = nil,
            hours: Double? = nil,
            timesheetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            timesheetLines: [Xero.Payroll.AU.TimesheetLine]? = nil,
            updatedDateUtc: String? = nil,
            validationErrors: [Xero.Payroll.AU.ValidationError]? = nil
        ) {
            self.employeeId = employeeId
            self.startDate = startDate
            self.endDate = endDate
            self.status = status
            self.hours = hours
            self.timesheetId = timesheetId
            self.timesheetLines = timesheetLines
            self.updatedDateUtc = updatedDateUtc
            self.validationErrors = validationErrors
        }
    }
}

extension Xero.Payroll.AU.Timesheet.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DRAFT": .draft
            case "PROCESSED": .processed
            case "APPROVED": .approved
            case "REJECTED": .rejected
            case "REQUESTED": .requested
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "DRAFT"
        case .processed: "PROCESSED"
        case .approved: "APPROVED"
        case .rejected: "REJECTED"
        case .requested: "REQUESTED"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.AU.Timesheet {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case processed
        case approved
        case rejected
        case requested
        case other(String)
    }
}
