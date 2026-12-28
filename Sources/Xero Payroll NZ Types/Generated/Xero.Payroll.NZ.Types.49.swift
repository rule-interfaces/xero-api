import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaySlipObject: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.NZ.Pagination?
        public var problem: Xero.Payroll.NZ.Problem?
        @Named("paySlip")
        public var paySlip: Xero.Payroll.NZ.PaySlip?

        public init(pagination: Xero.Payroll.NZ.Pagination? = nil, problem: Xero.Payroll.NZ.Problem? = nil, paySlip: Xero.Payroll.NZ.PaySlip? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.paySlip = paySlip
        }
    }
}
