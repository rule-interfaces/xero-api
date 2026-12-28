public import Xero_Payroll_AU_Types

extension Xero.Payroll.AU.Path {
    public struct Timesheets: Sendable {
        package let contract: XeroPayrollAUContracts.API
    }
}

extension Xero.Payroll.AU.Path {
    public var timesheets: Xero.Payroll.AU.Path.Timesheets { .init(contract: contract) }
}

extension Xero.Payroll.AU.Path.Timesheets {
    public func list(
        _ query: XeroPayrollAUContracts.API.Timesheets.Request.ListQuery,
        _ headers: XeroPayrollAUContracts.API.Timesheets.Request.ListHeaders
    ) async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.Timesheets {
        try await self.contract.timesheets.list(query, headers)
    }

    public func create(
        _ headers: XeroPayrollAUContracts.API.Timesheets.Request.CreateHeaders,
        _ request: [Xero.Payroll.AU.Timesheet]
    ) async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.Timesheets {
        try await self.contract.timesheets.create(headers, request)
    }
}
