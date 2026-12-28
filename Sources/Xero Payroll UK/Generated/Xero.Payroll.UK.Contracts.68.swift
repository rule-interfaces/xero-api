public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_UK_Types

extension Xero.Payroll.UK.Path {
    public struct LeaveType: Sendable {
        package let contract: XeroPayrollUKContracts.API
        package let leaveTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.UK.Path {
    public func leaveType(_ leaveTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Payroll.UK.Path.LeaveType { .init(contract: contract, leaveTypeId: leaveTypeId) }
}

extension Xero.Payroll.UK.Path.LeaveType {
    public func get() async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.LeaveTypeObject { try await self.contract.leaveTypes.get(leaveTypeId: self.leaveTypeId) }
}
