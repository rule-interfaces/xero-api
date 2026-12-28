import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmployeeWorkingPatternsObject: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.NZ.Pagination?
        public var problem: Xero.Payroll.NZ.Problem?
        @Named("payeeWorkingPatterns")
        public var payeeWorkingPatterns: [Xero.Payroll.NZ.EmployeeWorkingPattern]?

        public init(pagination: Xero.Payroll.NZ.Pagination? = nil, problem: Xero.Payroll.NZ.Problem? = nil, payeeWorkingPatterns: [Xero.Payroll.NZ.EmployeeWorkingPattern]? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.payeeWorkingPatterns = payeeWorkingPatterns
        }
    }
}
