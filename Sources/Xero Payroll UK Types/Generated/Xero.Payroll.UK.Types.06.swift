import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.UK {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmployeeLeaveBalances: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.UK.Pagination?
        public var problem: Xero.Payroll.UK.Problem?
        @Named("leaveBalances")
        public var leaveBalances: [Xero.Payroll.UK.EmployeeLeaveBalance]?

        public init(pagination: Xero.Payroll.UK.Pagination? = nil, problem: Xero.Payroll.UK.Problem? = nil, leaveBalances: [Xero.Payroll.UK.EmployeeLeaveBalance]? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.leaveBalances = leaveBalances
        }
    }
}
