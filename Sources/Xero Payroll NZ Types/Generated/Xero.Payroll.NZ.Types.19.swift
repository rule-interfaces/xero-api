import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmployeeWorkingPatternWithWorkingWeeksObject: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.NZ.Pagination?
        public var problem: Xero.Payroll.NZ.Problem?
        @Named("payeeWorkingPattern")
        public var payeeWorkingPattern: Xero.Payroll.NZ.EmployeeWorkingPatternWithWorkingWeeks?

        public init(pagination: Xero.Payroll.NZ.Pagination? = nil, problem: Xero.Payroll.NZ.Problem? = nil, payeeWorkingPattern: Xero.Payroll.NZ.EmployeeWorkingPatternWithWorkingWeeks? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.payeeWorkingPattern = payeeWorkingPattern
        }
    }
}
