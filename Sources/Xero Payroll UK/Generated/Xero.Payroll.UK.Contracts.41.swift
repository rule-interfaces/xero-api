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
        _ headers: XeroPayrollUKContracts.API.LeaveTypes.Request.CreateHeaders,
        _ request: XeroPayrollUKContracts.API.LeaveTypes.Request.Create
    ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.LeaveTypeObject {
        try await self.contract.leaveTypes.create(headers, request)
    }
}
