import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.UK {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SalaryAndWageObject: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.UK.Pagination?
        public var problem: Xero.Payroll.UK.Problem?
        @Named("salaryAndWages")
        public var salaryAndWages: Xero.Payroll.UK.SalaryAndWage?

        public init(pagination: Xero.Payroll.UK.Pagination? = nil, problem: Xero.Payroll.UK.Problem? = nil, salaryAndWages: Xero.Payroll.UK.SalaryAndWage? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.salaryAndWages = salaryAndWages
        }
    }
}
