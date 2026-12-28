public import JSON
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Employees: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.NZ.Pagination?
        public var problem: Xero.Payroll.NZ.Problem?
        public var employees: [Xero.Payroll.NZ.Employee]?

        public init(pagination: Xero.Payroll.NZ.Pagination? = nil, problem: Xero.Payroll.NZ.Problem? = nil, employees: [Xero.Payroll.NZ.Employee]? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.employees = employees
        }
    }
}
