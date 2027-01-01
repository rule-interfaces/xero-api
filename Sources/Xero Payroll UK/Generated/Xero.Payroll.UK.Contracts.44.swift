public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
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
        name: String,
        calendarType: XeroPayrollUKContracts.API.PayRunCalendars.Request.Create.CalendarType,
        periodStartDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        paymentDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        payrollCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        periodEndDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        updatedDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.PayRunCalendarObject {
        try await self.contract.payRunCalendars.create(
            XeroPayrollUKContracts.API.PayRunCalendars.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroPayrollUKContracts.API.PayRunCalendars.Request.Create(
                name: name,
                calendarType: calendarType,
                periodStartDate: periodStartDate,
                paymentDate: paymentDate,
                payrollCalendarId: payrollCalendarId,
                periodEndDate: periodEndDate,
                updatedDateUtc: updatedDateUtc
            )
        )
    }
}
