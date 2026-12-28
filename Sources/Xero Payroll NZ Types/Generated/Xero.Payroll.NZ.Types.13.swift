import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EarningsTemplateObject: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.NZ.Pagination?
        public var problem: Xero.Payroll.NZ.Problem?
        @Named("earningTemplate")
        public var earningTemplate: Xero.Payroll.NZ.EarningsTemplate?

        public init(pagination: Xero.Payroll.NZ.Pagination? = nil, problem: Xero.Payroll.NZ.Problem? = nil, earningTemplate: Xero.Payroll.NZ.EarningsTemplate? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.earningTemplate = earningTemplate
        }
    }
}
