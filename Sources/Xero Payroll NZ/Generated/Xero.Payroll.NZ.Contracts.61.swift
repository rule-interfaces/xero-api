public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_NZ_Types

extension Xero.Payroll.NZ.Path {
    public struct LeaveType: Sendable {
        package let contract: XeroPayrollNZContracts.API
        package let leaveTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.NZ.Path {
    public func leaveType(_ leaveTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Payroll.NZ.Path.LeaveType { .init(contract: contract, leaveTypeId: leaveTypeId) }
}

extension Xero.Payroll.NZ.Path.LeaveType {
    public func get() async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.LeaveTypeObject { try await self.contract.leaveTypes.get(leaveTypeId: self.leaveTypeId) }
}
