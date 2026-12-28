public import JSON
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deductions: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.NZ.Pagination?
        public var problem: Xero.Payroll.NZ.Problem?
        public var deductions: [Xero.Payroll.NZ.Deduction]?

        public init(pagination: Xero.Payroll.NZ.Pagination? = nil, problem: Xero.Payroll.NZ.Problem? = nil, deductions: [Xero.Payroll.NZ.Deduction]? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.deductions = deductions
        }
    }
}
