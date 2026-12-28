import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LeaveTypeObject: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.NZ.Pagination?
        public var problem: Xero.Payroll.NZ.Problem?
        @Named("leaveType")
        public var leaveType: Xero.Payroll.NZ.LeaveType?

        public init(pagination: Xero.Payroll.NZ.Pagination? = nil, problem: Xero.Payroll.NZ.Problem? = nil, leaveType: Xero.Payroll.NZ.LeaveType? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.leaveType = leaveType
        }
    }
}
