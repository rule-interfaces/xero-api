import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.UK {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmployeePayTemplates: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.UK.Pagination?
        public var problem: Xero.Payroll.UK.Problem?
        @Named("earningTemplates")
        public var earningTemplates: [Xero.Payroll.UK.EarningsTemplate]?

        public init(pagination: Xero.Payroll.UK.Pagination? = nil, problem: Xero.Payroll.UK.Problem? = nil, earningTemplates: [Xero.Payroll.UK.EarningsTemplate]? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.earningTemplates = earningTemplates
        }
    }
}
