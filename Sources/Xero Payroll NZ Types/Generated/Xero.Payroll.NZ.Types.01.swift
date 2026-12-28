import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmployeeTaxObject: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.NZ.Pagination?
        public var problem: Xero.Payroll.NZ.Problem?
        @Named("employeeTax")
        public var employeeTax: Xero.Payroll.NZ.EmployeeTax?

        public init(pagination: Xero.Payroll.NZ.Pagination? = nil, problem: Xero.Payroll.NZ.Problem? = nil, employeeTax: Xero.Payroll.NZ.EmployeeTax? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.employeeTax = employeeTax
        }
    }
}
