import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.UK {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EarningsOrders: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.UK.Pagination?
        public var problem: Xero.Payroll.UK.Problem?
        @Named("statutoryDeductions")
        public var statutoryDeductions: [Xero.Payroll.UK.EarningsOrder]?

        public init(pagination: Xero.Payroll.UK.Pagination? = nil, problem: Xero.Payroll.UK.Problem? = nil, statutoryDeductions: [Xero.Payroll.UK.EarningsOrder]? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.statutoryDeductions = statutoryDeductions
        }
    }
}
