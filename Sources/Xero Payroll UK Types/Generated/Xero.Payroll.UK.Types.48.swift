import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.UK {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayslipObject: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.UK.Pagination?
        public var problem: Xero.Payroll.UK.Problem?
        @Named("paySlip")
        public var paySlip: Xero.Payroll.UK.Payslip?

        public init(pagination: Xero.Payroll.UK.Pagination? = nil, problem: Xero.Payroll.UK.Problem? = nil, paySlip: Xero.Payroll.UK.Payslip? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.paySlip = paySlip
        }
    }
}
