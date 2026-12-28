import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.UK {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EarningsTemplateObject: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.UK.Pagination?
        public var problem: Xero.Payroll.UK.Problem?
        @Named("earningTemplate")
        public var earningTemplate: Xero.Payroll.UK.EarningsTemplate?

        public init(pagination: Xero.Payroll.UK.Pagination? = nil, problem: Xero.Payroll.UK.Problem? = nil, earningTemplate: Xero.Payroll.UK.EarningsTemplate? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.earningTemplate = earningTemplate
        }
    }
}
