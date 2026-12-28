public import JSON
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmploymentObject: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.NZ.Pagination?
        public var problem: Xero.Payroll.NZ.Problem?
        public var employment: Xero.Payroll.NZ.Employment?

        public init(pagination: Xero.Payroll.NZ.Pagination? = nil, problem: Xero.Payroll.NZ.Problem? = nil, employment: Xero.Payroll.NZ.Employment? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.employment = employment
        }
    }
}
