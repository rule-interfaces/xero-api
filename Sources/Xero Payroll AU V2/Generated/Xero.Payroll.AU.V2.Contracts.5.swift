public import Xero_Payroll_AU_V2_Types

extension Xero.Payroll.AU.V2.Path {
    public struct Timesheets: Sendable {
        package let contract: XeroPayrollAUV2Contracts.API
    }
}

extension Xero.Payroll.AU.V2.Path {
    public var timesheets: Xero.Payroll.AU.V2.Path.Timesheets { .init(contract: contract) }
}

extension Xero.Payroll.AU.V2.Path.Timesheets {
    public func list(
        page: Int64? = nil,
        filter: String? = nil,
        status: String? = nil,
        startDate: String? = nil,
        endDate: String? = nil,
        sort: String? = nil
    ) async throws(Xero.Payroll.AU.V2.Failure) -> Xero.Payroll.AU.V2.Timesheets {
        try await self.contract.timesheets.list(
            XeroPayrollAUV2Contracts.API.Timesheets.Request.ListQuery(page: page, filter: filter, status: status, startDate: startDate, endDate: endDate, sort: sort)
        )
    }

    public func create(
        _ headers: XeroPayrollAUV2Contracts.API.Timesheets.Request.CreateHeaders,
        _ request: XeroPayrollAUV2Contracts.API.Timesheets.Request.Create
    ) async throws(Xero.Payroll.AU.V2.Failure) -> Xero.Payroll.AU.V2.TimesheetObject {
        try await self.contract.timesheets.create(headers, request)
    }
}
