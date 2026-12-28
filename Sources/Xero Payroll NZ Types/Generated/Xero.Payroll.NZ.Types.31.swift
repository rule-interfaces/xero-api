public import JSON
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Superannuations: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.NZ.Pagination?
        public var problem: Xero.Payroll.NZ.Problem?
        public var benefits: [Xero.Payroll.NZ.Benefit]?

        public init(pagination: Xero.Payroll.NZ.Pagination? = nil, problem: Xero.Payroll.NZ.Problem? = nil, benefits: [Xero.Payroll.NZ.Benefit]? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.benefits = benefits
        }
    }
}
