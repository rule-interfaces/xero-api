import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodObject: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.NZ.Pagination?
        public var problem: Xero.Payroll.NZ.Problem?
        @Named("paymentMethod")
        public var paymentMethod: Xero.Payroll.NZ.PaymentMethod?

        public init(pagination: Xero.Payroll.NZ.Pagination? = nil, problem: Xero.Payroll.NZ.Problem? = nil, paymentMethod: Xero.Payroll.NZ.PaymentMethod? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.paymentMethod = paymentMethod
        }
    }
}
