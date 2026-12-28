public import Xero_Payroll_UK_Types

extension Xero.Payroll.UK.Path {
    public struct PayRunCalendars: Sendable {
        package let contract: XeroPayrollUKContracts.API
    }
}

extension Xero.Payroll.UK.Path {
    public var payRunCalendars: Xero.Payroll.UK.Path.PayRunCalendars { .init(contract: contract) }
}

extension Xero.Payroll.UK.Path.PayRunCalendars {
    public func list(page: Int64? = nil) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.PayRunCalendars {
        try await self.contract.payRunCalendars.list(XeroPayrollUKContracts.API.PayRunCalendars.Request.ListQuery(page: page))
    }

    public func create(
        _ headers: XeroPayrollUKContracts.API.PayRunCalendars.Request.CreateHeaders,
        _ request: XeroPayrollUKContracts.API.PayRunCalendars.Request.Create
    ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.PayRunCalendarObject {
        try await self.contract.payRunCalendars.create(headers, request)
    }
}
