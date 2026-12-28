public import JSON
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LeavePeriods: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.NZ.Pagination?
        public var problem: Xero.Payroll.NZ.Problem?
        public var periods: [Xero.Payroll.NZ.LeavePeriod]?

        public init(pagination: Xero.Payroll.NZ.Pagination? = nil, problem: Xero.Payroll.NZ.Problem? = nil, periods: [Xero.Payroll.NZ.LeavePeriod]? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.periods = periods
        }
    }
}
