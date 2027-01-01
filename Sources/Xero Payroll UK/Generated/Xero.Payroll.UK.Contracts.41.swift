public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Xero_Payroll_UK_Types

extension Xero.Payroll.UK.Path {
    public struct LeaveTypes: Sendable {
        package let contract: XeroPayrollUKContracts.API
    }
}

extension Xero.Payroll.UK.Path {
    public var leaveTypes: Xero.Payroll.UK.Path.LeaveTypes { .init(contract: contract) }
}

extension Xero.Payroll.UK.Path.LeaveTypes {
    public func list(page: Int64? = nil, activeOnly: Bool? = nil) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.LeaveTypes {
        try await self.contract.leaveTypes.list(XeroPayrollUKContracts.API.LeaveTypes.Request.ListQuery(page: page, activeOnly: activeOnly))
    }

    public func create(
        name: String,
        isPaidLeave: Bool,
        showOnPayslip: Bool,
        leaveId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        leaveTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        updatedDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        isActive: Bool? = nil,
        isStatutoryLeave: Bool? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.LeaveTypeObject {
        try await self.contract.leaveTypes.create(
            XeroPayrollUKContracts.API.LeaveTypes.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroPayrollUKContracts.API.LeaveTypes.Request.Create(
                name: name,
                isPaidLeave: isPaidLeave,
                showOnPayslip: showOnPayslip,
                leaveId: leaveId,
                leaveTypeId: leaveTypeId,
                updatedDateUtc: updatedDateUtc,
                isActive: isActive,
                isStatutoryLeave: isStatutoryLeave
            )
        )
    }
}
