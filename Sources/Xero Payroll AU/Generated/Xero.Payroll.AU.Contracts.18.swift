public import Coder
public import IETF_RFC_3339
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
        where: String? = nil,
        order: String? = nil,
        page: Int64? = nil,
        ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.PayrollCalendars {
        try await self.contract.payrollCalendars.list(
            XeroPayrollAUContracts.API.PayrollCalendars.Request.ListQuery(where: `where`, order: order, page: page),
            XeroPayrollAUContracts.API.PayrollCalendars.Request.ListHeaders(ifModifiedSince: ifModifiedSince)
        )
    }

    public func create(
        _ headers: XeroPayrollAUContracts.API.PayrollCalendars.Request.CreateHeaders,
        _ request: [Xero.Payroll.AU.PayrollCalendar]
    ) async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.PayrollCalendars {
        try await self.contract.payrollCalendars.create(headers, request)
    }
}
