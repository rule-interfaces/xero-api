import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.UK {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmployeeStatutorySickLeaveObject: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.UK.Pagination?
        public var problem: Xero.Payroll.UK.Problem?
        @Named("statutorySickLeave")
        public var statutorySickLeave: Xero.Payroll.UK.EmployeeStatutorySickLeave?

        public init(pagination: Xero.Payroll.UK.Pagination? = nil, problem: Xero.Payroll.UK.Problem? = nil, statutorySickLeave: Xero.Payroll.UK.EmployeeStatutorySickLeave? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.statutorySickLeave = statutorySickLeave
        }
    }
}
