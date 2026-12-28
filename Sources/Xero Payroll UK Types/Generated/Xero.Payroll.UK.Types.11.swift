import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.UK {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodObject: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.UK.Pagination?
        public var problem: Xero.Payroll.UK.Problem?
        @Named("paymentMethod")
        public var paymentMethod: Xero.Payroll.UK.PaymentMethod?

        public init(pagination: Xero.Payroll.UK.Pagination? = nil, problem: Xero.Payroll.UK.Problem? = nil, paymentMethod: Xero.Payroll.UK.PaymentMethod? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.paymentMethod = paymentMethod
        }
    }
}
