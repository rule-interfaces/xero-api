import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.AU {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LeaveApplications: Hashable, Sendable, JSON.Coded {
        @Named("LeaveApplications")
        public var leaveApplications: [Xero.Payroll.AU.LeaveApplication]?

        public init(leaveApplications: [Xero.Payroll.AU.LeaveApplication]? = nil) {
            self.leaveApplications = leaveApplications
        }
    }
}
