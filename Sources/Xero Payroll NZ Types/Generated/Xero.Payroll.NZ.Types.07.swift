import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmployeeLeaveBalances: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.NZ.Pagination?
        public var problem: Xero.Payroll.NZ.Problem?
        @Named("leaveBalances")
        public var leaveBalances: [Xero.Payroll.NZ.EmployeeLeaveBalance]?

        public init(pagination: Xero.Payroll.NZ.Pagination? = nil, problem: Xero.Payroll.NZ.Problem? = nil, leaveBalances: [Xero.Payroll.NZ.EmployeeLeaveBalance]? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.leaveBalances = leaveBalances
        }
    }
}
