public import JSON
public import JSON_Macros

extension Xero.Payroll.UK {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmployeeObject: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.UK.Pagination?
        public var employee: Xero.Payroll.UK.Employee?
        public var problem: Xero.Payroll.UK.Problem?

        public init(pagination: Xero.Payroll.UK.Pagination? = nil, employee: Xero.Payroll.UK.Employee? = nil, problem: Xero.Payroll.UK.Problem? = nil) {
            self.pagination = pagination
            self.employee = employee
            self.problem = problem
        }
    }
}
