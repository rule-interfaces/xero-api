public import JSON
public import JSON_Macros

extension Xero.Payroll.UK {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmployeeLeaveObject: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.UK.Pagination?
        public var problem: Xero.Payroll.UK.Problem?
        public var leave: Xero.Payroll.UK.EmployeeLeave?

        public init(pagination: Xero.Payroll.UK.Pagination? = nil, problem: Xero.Payroll.UK.Problem? = nil, leave: Xero.Payroll.UK.EmployeeLeave? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.leave = leave
        }
    }
}
