import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.UK {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmployeeLeaveTypes: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.UK.Pagination?
        public var problem: Xero.Payroll.UK.Problem?
        @Named("leaveTypes")
        public var leaveTypes: [Xero.Payroll.UK.EmployeeLeaveType]?

        public init(pagination: Xero.Payroll.UK.Pagination? = nil, problem: Xero.Payroll.UK.Problem? = nil, leaveTypes: [Xero.Payroll.UK.EmployeeLeaveType]? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.leaveTypes = leaveTypes
        }
    }
}
