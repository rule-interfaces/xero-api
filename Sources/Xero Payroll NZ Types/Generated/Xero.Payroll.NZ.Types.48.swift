import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaySlips: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.NZ.Pagination?
        public var problem: Xero.Payroll.NZ.Problem?
        @Named("paySlips")
        public var paySlips: [Xero.Payroll.NZ.PaySlip]?

        public init(pagination: Xero.Payroll.NZ.Pagination? = nil, problem: Xero.Payroll.NZ.Problem? = nil, paySlips: [Xero.Payroll.NZ.PaySlip]? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.paySlips = paySlips
        }
    }
}
