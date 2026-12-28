public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_UK_Types

extension Xero.Payroll.UK.Path {
    public struct PayRunCalendar: Sendable {
        package let contract: XeroPayrollUKContracts.API
        package let payRunCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.UK.Path {
    public func payRunCalendar(_ payRunCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Payroll.UK.Path.PayRunCalendar { .init(contract: contract, payRunCalendarId: payRunCalendarId) }
}

extension Xero.Payroll.UK.Path.PayRunCalendar {
    public func get() async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.PayRunCalendarObject { try await self.contract.payRunCalendars.get(payRunCalendarId: self.payRunCalendarId) }
}
