import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.UK {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmployeePayTemplateObject: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.UK.Pagination?
        public var problem: Xero.Payroll.UK.Problem?
        @Named("payTemplate")
        public var payTemplate: Xero.Payroll.UK.EmployeePayTemplate?

        public init(pagination: Xero.Payroll.UK.Pagination? = nil, problem: Xero.Payroll.UK.Problem? = nil, payTemplate: Xero.Payroll.UK.EmployeePayTemplate? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.payTemplate = payTemplate
        }
    }
}
