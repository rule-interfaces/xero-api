public import JSON
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmployeeObject: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.NZ.Pagination?
        public var employee: Xero.Payroll.NZ.Employee?
        public var problem: Xero.Payroll.NZ.Problem?

        public init(pagination: Xero.Payroll.NZ.Pagination? = nil, employee: Xero.Payroll.NZ.Employee? = nil, problem: Xero.Payroll.NZ.Problem? = nil) {
            self.pagination = pagination
            self.employee = employee
            self.problem = problem
        }
    }
}
