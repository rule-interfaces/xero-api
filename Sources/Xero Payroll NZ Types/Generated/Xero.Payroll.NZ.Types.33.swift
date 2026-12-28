import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EarningsRates: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.NZ.Pagination?
        public var problem: Xero.Payroll.NZ.Problem?
        @Named("earningsRates")
        public var earningsRates: [Xero.Payroll.NZ.EarningsRate]?

        public init(pagination: Xero.Payroll.NZ.Pagination? = nil, problem: Xero.Payroll.NZ.Problem? = nil, earningsRates: [Xero.Payroll.NZ.EarningsRate]? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.earningsRates = earningsRates
        }
    }
}
