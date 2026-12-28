public import Xero_Payroll_AU_Types

extension Xero.Payroll.AU.Path.LeaveApplications {
    public struct V2: Sendable {
        package let contract: XeroPayrollAUContracts.API
    }
}

extension Xero.Payroll.AU.Path.LeaveApplications {
    public var v2: Xero.Payroll.AU.Path.LeaveApplications.V2 { .init(contract: contract) }
}

extension Xero.Payroll.AU.Path.LeaveApplications.V2 {
    public func list(
        _ query: XeroPayrollAUContracts.API.LeaveApplications.V2.Request.ListQuery,
        _ headers: XeroPayrollAUContracts.API.LeaveApplications.V2.Request.ListHeaders
    ) async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.LeaveApplications {
        try await self.contract.leaveApplications.v2.list(query, headers)
    }
}
