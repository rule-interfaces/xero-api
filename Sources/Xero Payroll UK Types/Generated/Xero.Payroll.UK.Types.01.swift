import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.UK {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmployeeTaxObject: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.UK.Pagination?
        public var problem: Xero.Payroll.UK.Problem?
        @Named("employeeTax")
        public var employeeTax: Xero.Payroll.UK.EmployeeTax?

        public init(pagination: Xero.Payroll.UK.Pagination? = nil, problem: Xero.Payroll.UK.Problem? = nil, employeeTax: Xero.Payroll.UK.EmployeeTax? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.employeeTax = employeeTax
        }
    }
}
