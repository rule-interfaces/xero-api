import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayRuns: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.NZ.Pagination?
        public var problem: Xero.Payroll.NZ.Problem?
        @Named("payRuns")
        public var payRuns: [Xero.Payroll.NZ.PayRun]?

        public init(pagination: Xero.Payroll.NZ.Pagination? = nil, problem: Xero.Payroll.NZ.Problem? = nil, payRuns: [Xero.Payroll.NZ.PayRun]? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.payRuns = payRuns
        }
    }
}
