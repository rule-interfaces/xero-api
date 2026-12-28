import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimesheetLineObject: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.NZ.Pagination?
        public var problem: Xero.Payroll.NZ.Problem?
        @Named("timesheetLine")
        public var timesheetLine: Xero.Payroll.NZ.TimesheetLine?

        public init(pagination: Xero.Payroll.NZ.Pagination? = nil, problem: Xero.Payroll.NZ.Problem? = nil, timesheetLine: Xero.Payroll.NZ.TimesheetLine? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.timesheetLine = timesheetLine
        }
    }
}
