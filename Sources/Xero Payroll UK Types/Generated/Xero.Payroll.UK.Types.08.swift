public import JSON
public import JSON_Macros

extension Xero.Payroll.UK {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LeavePeriods: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.UK.Pagination?
        public var problem: Xero.Payroll.UK.Problem?
        public var periods: [Xero.Payroll.UK.LeavePeriod]?

        public init(pagination: Xero.Payroll.UK.Pagination? = nil, problem: Xero.Payroll.UK.Problem? = nil, periods: [Xero.Payroll.UK.LeavePeriod]? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.periods = periods
        }
    }
}
