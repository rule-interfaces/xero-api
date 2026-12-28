public import JSON
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Timesheets: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.NZ.Pagination?
        public var problem: Xero.Payroll.NZ.Problem?
        public var timesheets: [Xero.Payroll.NZ.Timesheet]?

        public init(pagination: Xero.Payroll.NZ.Pagination? = nil, problem: Xero.Payroll.NZ.Problem? = nil, timesheets: [Xero.Payroll.NZ.Timesheet]? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.timesheets = timesheets
        }
    }
}
