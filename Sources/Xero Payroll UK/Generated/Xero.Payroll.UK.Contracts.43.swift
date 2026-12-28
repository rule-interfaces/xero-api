public import Xero_Payroll_UK_Types

extension Xero.Payroll.UK.Path {
    public struct Timesheets: Sendable {
        package let contract: XeroPayrollUKContracts.API
    }
}

extension Xero.Payroll.UK.Path {
    public var timesheets: Xero.Payroll.UK.Path.Timesheets { .init(contract: contract) }
}

extension Xero.Payroll.UK.Path.Timesheets {
    public func list(
        page: Int64? = nil,
        filter: String? = nil,
        status: String? = nil,
        startDate: String? = nil,
        endDate: String? = nil,
        sort: String? = nil
    ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.Timesheets {
        try await self.contract.timesheets.list(XeroPayrollUKContracts.API.Timesheets.Request.ListQuery(page: page, filter: filter, status: status, startDate: startDate, endDate: endDate, sort: sort))
    }

    public func create(
        _ headers: XeroPayrollUKContracts.API.Timesheets.Request.CreateHeaders,
        _ request: XeroPayrollUKContracts.API.Timesheets.Request.Create
    ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.TimesheetObject {
        try await self.contract.timesheets.create(headers, request)
    }
}
