import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SalaryAndWageObject: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.NZ.Pagination?
        public var problem: Xero.Payroll.NZ.Problem?
        @Named("salaryAndWages")
        public var salaryAndWages: Xero.Payroll.NZ.SalaryAndWage?

        public init(pagination: Xero.Payroll.NZ.Pagination? = nil, problem: Xero.Payroll.NZ.Problem? = nil, salaryAndWages: Xero.Payroll.NZ.SalaryAndWage? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.salaryAndWages = salaryAndWages
        }
    }
}
