public import JSON
public import JSON_Macros

extension Xero.Payroll.UK {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Employees: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.UK.Pagination?
        public var problem: Xero.Payroll.UK.Problem?
        public var employees: [Xero.Payroll.UK.Employee]?

        public init(pagination: Xero.Payroll.UK.Pagination? = nil, problem: Xero.Payroll.UK.Problem? = nil, employees: [Xero.Payroll.UK.Employee]? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.employees = employees
        }
    }
}
