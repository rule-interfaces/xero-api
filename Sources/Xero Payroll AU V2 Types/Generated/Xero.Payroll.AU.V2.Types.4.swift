public import JSON
public import JSON_Macros

extension Xero.Payroll.AU.V2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimesheetObject: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.AU.V2.Pagination?
        public var problem: Xero.Payroll.AU.V2.Problem?
        public var timesheet: Xero.Payroll.AU.V2.Timesheet?

        public init(pagination: Xero.Payroll.AU.V2.Pagination? = nil, problem: Xero.Payroll.AU.V2.Problem? = nil, timesheet: Xero.Payroll.AU.V2.Timesheet? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.timesheet = timesheet
        }
    }
}
