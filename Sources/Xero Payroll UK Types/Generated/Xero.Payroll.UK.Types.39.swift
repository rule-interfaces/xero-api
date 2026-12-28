import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.UK {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimesheetLineObject: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.UK.Pagination?
        public var problem: Xero.Payroll.UK.Problem?
        @Named("timesheetLine")
        public var timesheetLine: Xero.Payroll.UK.TimesheetLine?

        public init(pagination: Xero.Payroll.UK.Pagination? = nil, problem: Xero.Payroll.UK.Problem? = nil, timesheetLine: Xero.Payroll.UK.TimesheetLine? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.timesheetLine = timesheetLine
        }
    }
}
