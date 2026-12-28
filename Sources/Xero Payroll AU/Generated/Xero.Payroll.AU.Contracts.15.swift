public import Xero_Payroll_AU_Types

extension Xero.Payroll.AU.Path {
    public struct LeaveApplications: Sendable {
        package let contract: XeroPayrollAUContracts.API
    }
}

extension Xero.Payroll.AU.Path {
    public var leaveApplications: Xero.Payroll.AU.Path.LeaveApplications { .init(contract: contract) }
}

extension Xero.Payroll.AU.Path.LeaveApplications {
    public func list(
        _ query: XeroPayrollAUContracts.API.LeaveApplications.Request.ListQuery,
        _ headers: XeroPayrollAUContracts.API.LeaveApplications.Request.ListHeaders
    ) async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.LeaveApplications {
        try await self.contract.leaveApplications.list(query, headers)
    }

    public func create(
        _ headers: XeroPayrollAUContracts.API.LeaveApplications.Request.CreateHeaders,
        _ request: [Xero.Payroll.AU.LeaveApplication]
    ) async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.LeaveApplications {
        try await self.contract.leaveApplications.create(headers, request)
    }
}
