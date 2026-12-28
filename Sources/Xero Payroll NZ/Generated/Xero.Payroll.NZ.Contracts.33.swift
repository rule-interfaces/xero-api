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
        _ headers: XeroPayrollNZContracts.API.LeaveTypes.Request.CreateHeaders,
        _ request: XeroPayrollNZContracts.API.LeaveTypes.Request.Create
    ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.LeaveTypeObject {
        try await self.contract.leaveTypes.create(headers, request)
    }
}
