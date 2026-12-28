public import JSON
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimesheetObject: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.NZ.Pagination?
        public var problem: Xero.Payroll.NZ.Problem?
        public var timesheet: Xero.Payroll.NZ.Timesheet?

        public init(pagination: Xero.Payroll.NZ.Pagination? = nil, problem: Xero.Payroll.NZ.Problem? = nil, timesheet: Xero.Payroll.NZ.Timesheet? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.timesheet = timesheet
        }
    }
}
