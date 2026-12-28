public import JSON
public import JSON_Macros

extension Xero.Payroll.UK {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Timesheets: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.UK.Pagination?
        public var problem: Xero.Payroll.UK.Problem?
        public var timesheets: [Xero.Payroll.UK.Timesheet]?

        public init(pagination: Xero.Payroll.UK.Pagination? = nil, problem: Xero.Payroll.UK.Problem? = nil, timesheets: [Xero.Payroll.UK.Timesheet]? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.timesheets = timesheets
        }
    }
}
