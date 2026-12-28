public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_NZ_Types

extension Xero.Payroll.NZ.Path {
    public struct PayrollCalendar: Sendable {
        package let contract: XeroPayrollNZContracts.API
        package let payrollCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.NZ.Path {
    public func payrollCalendar(_ payrollCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Payroll.NZ.Path.PayrollCalendar {
        .init(contract: contract, payrollCalendarId: payrollCalendarId)
    }
}

extension Xero.Payroll.NZ.Path.PayrollCalendar {
    public func get() async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.PayRunCalendarObject { try await self.contract.payRunCalendars.get(payrollCalendarId: self.payrollCalendarId) }
}
