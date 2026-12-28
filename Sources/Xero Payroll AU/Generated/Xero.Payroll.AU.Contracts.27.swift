public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_AU_Types

extension Xero.Payroll.AU.Path {
    public struct PayrollCalendar: Sendable {
        package let contract: XeroPayrollAUContracts.API
        package let payrollCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.AU.Path {
    public func payrollCalendar(_ payrollCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Payroll.AU.Path.PayrollCalendar {
        .init(contract: contract, payrollCalendarId: payrollCalendarId)
    }
}

extension Xero.Payroll.AU.Path.PayrollCalendar {
    public func get() async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.PayrollCalendars { try await self.contract.payrollCalendars.get(payrollCalendarId: self.payrollCalendarId) }
}
