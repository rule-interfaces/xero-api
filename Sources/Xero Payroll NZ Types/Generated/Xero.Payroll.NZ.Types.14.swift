import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmployeePayTemplates: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.NZ.Pagination?
        public var problem: Xero.Payroll.NZ.Problem?
        @Named("payTemplate")
        public var payTemplate: Xero.Payroll.NZ.EmployeePayTemplate?

        public init(pagination: Xero.Payroll.NZ.Pagination? = nil, problem: Xero.Payroll.NZ.Problem? = nil, payTemplate: Xero.Payroll.NZ.EmployeePayTemplate? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.payTemplate = payTemplate
        }
    }
}
