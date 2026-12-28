import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.UK {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayRunObject: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.UK.Pagination?
        public var problem: Xero.Payroll.UK.Problem?
        @Named("payRun")
        public var payRun: Xero.Payroll.UK.PayRun?

        public init(pagination: Xero.Payroll.UK.Pagination? = nil, problem: Xero.Payroll.UK.Problem? = nil, payRun: Xero.Payroll.UK.PayRun? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.payRun = payRun
        }
    }
}
