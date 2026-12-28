public import Xero_Payroll_AU_Types

extension Xero.Payroll.AU.Path {
    public struct PayrollCalendars: Sendable {
        package let contract: XeroPayrollAUContracts.API
    }
}

extension Xero.Payroll.AU.Path {
    public var payrollCalendars: Xero.Payroll.AU.Path.PayrollCalendars { .init(contract: contract) }
}

extension Xero.Payroll.AU.Path.PayrollCalendars {
    public func list(
        _ query: XeroPayrollAUContracts.API.PayrollCalendars.Request.ListQuery,
        _ headers: XeroPayrollAUContracts.API.PayrollCalendars.Request.ListHeaders
    ) async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.PayrollCalendars {
        try await self.contract.payrollCalendars.list(query, headers)
    }

    public func create(
        _ headers: XeroPayrollAUContracts.API.PayrollCalendars.Request.CreateHeaders,
        _ request: [Xero.Payroll.AU.PayrollCalendar]
    ) async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.PayrollCalendars {
        try await self.contract.payrollCalendars.create(headers, request)
    }
}
