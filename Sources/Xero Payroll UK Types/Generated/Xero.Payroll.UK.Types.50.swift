public import JSON
public import JSON_Macros

extension Xero.Payroll.UK {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.UK.Pagination?
        public var problem: Xero.Payroll.UK.Problem?
        public var settings: Xero.Payroll.UK.Accounts?

        public init(pagination: Xero.Payroll.UK.Pagination? = nil, problem: Xero.Payroll.UK.Problem? = nil, settings: Xero.Payroll.UK.Accounts? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.settings = settings
        }
    }
}
