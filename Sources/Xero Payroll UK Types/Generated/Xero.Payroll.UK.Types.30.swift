public import JSON
public import JSON_Macros

extension Xero.Payroll.UK {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeductionObject: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.UK.Pagination?
        public var problem: Xero.Payroll.UK.Problem?
        public var deduction: Xero.Payroll.UK.Deduction?

        public init(pagination: Xero.Payroll.UK.Pagination? = nil, problem: Xero.Payroll.UK.Problem? = nil, deduction: Xero.Payroll.UK.Deduction? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.deduction = deduction
        }
    }
}
