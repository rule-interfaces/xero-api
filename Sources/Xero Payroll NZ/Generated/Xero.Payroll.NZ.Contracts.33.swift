public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Xero_Payroll_NZ_Types

extension Xero.Payroll.NZ.Path {
    public struct LeaveTypes: Sendable {
        package let contract: XeroPayrollNZContracts.API
    }
}

extension Xero.Payroll.NZ.Path {
    public var leaveTypes: Xero.Payroll.NZ.Path.LeaveTypes { .init(contract: contract) }
}

extension Xero.Payroll.NZ.Path.LeaveTypes {
    public func list(page: Int64? = nil, activeOnly: Bool? = nil) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.LeaveTypes {
        try await self.contract.leaveTypes.list(XeroPayrollNZContracts.API.LeaveTypes.Request.ListQuery(page: page, activeOnly: activeOnly))
    }

    public func create(
        name: String,
        isPaidLeave: Bool,
        showOnPayslip: Bool,
        leaveTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        updatedDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        isActive: Bool? = nil,
        typeOfUnits: String? = nil,
        typeOfUnitsToAccrue: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.LeaveTypeObject {
        try await self.contract.leaveTypes.create(
            XeroPayrollNZContracts.API.LeaveTypes.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroPayrollNZContracts.API.LeaveTypes.Request.Create(
                name: name,
                isPaidLeave: isPaidLeave,
                showOnPayslip: showOnPayslip,
                leaveTypeId: leaveTypeId,
                updatedDateUtc: updatedDateUtc,
                isActive: isActive,
                typeOfUnits: typeOfUnits,
                typeOfUnitsToAccrue: typeOfUnitsToAccrue
            )
        )
    }
}
