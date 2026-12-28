public import JSON
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmployeeLeaveObject: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.NZ.Pagination?
        public var problem: Xero.Payroll.NZ.Problem?
        public var leave: Xero.Payroll.NZ.EmployeeLeave?

        public init(pagination: Xero.Payroll.NZ.Pagination? = nil, problem: Xero.Payroll.NZ.Problem? = nil, leave: Xero.Payroll.NZ.EmployeeLeave? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.leave = leave
        }
    }
}
