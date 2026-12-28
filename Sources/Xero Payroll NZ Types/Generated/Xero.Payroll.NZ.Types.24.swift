import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmployeeLeaveSetupObject: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.NZ.Pagination?
        public var problem: Xero.Payroll.NZ.Problem?
        @Named("leaveSetup")
        public var leaveSetup: Xero.Payroll.NZ.EmployeeLeaveSetup?

        public init(pagination: Xero.Payroll.NZ.Pagination? = nil, problem: Xero.Payroll.NZ.Problem? = nil, leaveSetup: Xero.Payroll.NZ.EmployeeLeaveSetup? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.leaveSetup = leaveSetup
        }
    }
}
