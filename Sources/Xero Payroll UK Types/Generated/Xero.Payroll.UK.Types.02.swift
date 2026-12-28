import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.UK {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmployeeOpeningBalancesObject: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.UK.Pagination?
        public var problem: Xero.Payroll.UK.Problem?
        @Named("openingBalances")
        public var openingBalances: Xero.Payroll.UK.EmployeeOpeningBalances?

        public init(pagination: Xero.Payroll.UK.Pagination? = nil, problem: Xero.Payroll.UK.Problem? = nil, openingBalances: Xero.Payroll.UK.EmployeeOpeningBalances? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.openingBalances = openingBalances
        }
    }
}
