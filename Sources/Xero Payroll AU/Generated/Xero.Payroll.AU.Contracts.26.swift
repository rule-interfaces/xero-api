public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_AU_Types

extension Xero.Payroll.AU.Path {
    public struct LeaveApplication: Sendable {
        package let contract: XeroPayrollAUContracts.API
        package let leaveApplicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.AU.Path {
    public func leaveApplication(_ leaveApplicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Payroll.AU.Path.LeaveApplication {
        .init(contract: contract, leaveApplicationId: leaveApplicationId)
    }
}

extension Xero.Payroll.AU.Path.LeaveApplication {
    public func get() async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.LeaveApplications { try await self.contract.leaveApplications.get(leaveApplicationId: self.leaveApplicationId) }

    public func update(
        _ headers: XeroPayrollAUContracts.API.LeaveApplications.Request.UpdateHeaders,
        _ request: [Xero.Payroll.AU.LeaveApplication]
    ) async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.LeaveApplications {
        try await self.contract.leaveApplications.update(leaveApplicationId: self.leaveApplicationId, headers, request)
    }

    public func approve(idempotencyKey: String? = nil) async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.LeaveApplications {
        try await self.contract.leaveApplications.approve(
            leaveApplicationId: self.leaveApplicationId,
            XeroPayrollAUContracts.API.LeaveApplications.Request.ApproveHeaders(idempotencyKey: idempotencyKey)
        )
    }

    public func reject(idempotencyKey: String? = nil) async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.LeaveApplications {
        try await self.contract.leaveApplications.reject(
            leaveApplicationId: self.leaveApplicationId,
            XeroPayrollAUContracts.API.LeaveApplications.Request.RejectHeaders(idempotencyKey: idempotencyKey)
        )
    }
}
