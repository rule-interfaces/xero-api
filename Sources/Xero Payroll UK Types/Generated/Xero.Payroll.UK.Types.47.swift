import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.UK {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payslips: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.UK.Pagination?
        public var problem: Xero.Payroll.UK.Problem?
        @Named("paySlips")
        public var paySlips: [Xero.Payroll.UK.Payslip]?

        public init(pagination: Xero.Payroll.UK.Pagination? = nil, problem: Xero.Payroll.UK.Problem? = nil, paySlips: [Xero.Payroll.UK.Payslip]? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.paySlips = paySlips
        }
    }
}
