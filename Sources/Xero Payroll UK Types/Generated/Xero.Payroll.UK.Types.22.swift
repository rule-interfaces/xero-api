public import JSON
public import JSON_Macros

extension Xero.Payroll.UK {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmploymentObject: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.UK.Pagination?
        public var problem: Xero.Payroll.UK.Problem?
        public var employment: Xero.Payroll.UK.Employment?

        public init(pagination: Xero.Payroll.UK.Pagination? = nil, problem: Xero.Payroll.UK.Problem? = nil, employment: Xero.Payroll.UK.Employment? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.employment = employment
        }
    }
}
