public import Xero_Payroll_NZ_Types

extension Xero.Payroll.NZ.Path {
    public struct PayRunCalendars: Sendable {
        package let contract: XeroPayrollNZContracts.API
    }
}

extension Xero.Payroll.NZ.Path {
    public var payRunCalendars: Xero.Payroll.NZ.Path.PayRunCalendars { .init(contract: contract) }
}

extension Xero.Payroll.NZ.Path.PayRunCalendars {
    public func list(page: Int64? = nil) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.PayRunCalendars {
        try await self.contract.payRunCalendars.list(XeroPayrollNZContracts.API.PayRunCalendars.Request.ListQuery(page: page))
    }

    public func create(
        _ headers: XeroPayrollNZContracts.API.PayRunCalendars.Request.CreateHeaders,
        _ request: XeroPayrollNZContracts.API.PayRunCalendars.Request.Create
    ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.PayRunCalendarObject {
        try await self.contract.payRunCalendars.create(headers, request)
    }
}
