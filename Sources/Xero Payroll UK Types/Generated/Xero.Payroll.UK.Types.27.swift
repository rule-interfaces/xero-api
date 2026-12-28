public import JSON
public import JSON_Macros

extension Xero.Payroll.UK {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Benefits: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.UK.Pagination?
        public var problem: Xero.Payroll.UK.Problem?
        public var benefits: [Xero.Payroll.UK.Benefit]?

        public init(pagination: Xero.Payroll.UK.Pagination? = nil, problem: Xero.Payroll.UK.Problem? = nil, benefits: [Xero.Payroll.UK.Benefit]? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.benefits = benefits
        }
    }
}
