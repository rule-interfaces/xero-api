public import Xero_Payroll_NZ_Types

extension Xero.Payroll.NZ.Path {
    public struct Timesheets: Sendable {
        package let contract: XeroPayrollNZContracts.API
    }
}

extension Xero.Payroll.NZ.Path {
    public var timesheets: Xero.Payroll.NZ.Path.Timesheets { .init(contract: contract) }
}

extension Xero.Payroll.NZ.Path.Timesheets {
    public func list(
        page: Int64? = nil,
        filter: String? = nil,
        status: String? = nil,
        startDate: String? = nil,
        endDate: String? = nil,
        sort: String? = nil
    ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.Timesheets {
        try await self.contract.timesheets.list(XeroPayrollNZContracts.API.Timesheets.Request.ListQuery(page: page, filter: filter, status: status, startDate: startDate, endDate: endDate, sort: sort))
    }

    public func create(
        _ headers: XeroPayrollNZContracts.API.Timesheets.Request.CreateHeaders,
        _ request: XeroPayrollNZContracts.API.Timesheets.Request.Create
    ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.TimesheetObject {
        try await self.contract.timesheets.create(headers, request)
    }
}
