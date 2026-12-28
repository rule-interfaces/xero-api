import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmployeeOpeningBalancesObject: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.NZ.Pagination?
        public var problem: Xero.Payroll.NZ.Problem?
        @Named("openingBalances")
        public var openingBalances: [Xero.Payroll.NZ.EmployeeOpeningBalance]?

        public init(pagination: Xero.Payroll.NZ.Pagination? = nil, problem: Xero.Payroll.NZ.Problem? = nil, openingBalances: [Xero.Payroll.NZ.EmployeeOpeningBalance]? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.openingBalances = openingBalances
        }
    }
}
