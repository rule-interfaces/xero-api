public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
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
        name: String,
        calendarType: XeroPayrollNZContracts.API.PayRunCalendars.Request.Create.CalendarType,
        periodStartDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        paymentDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        payrollCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        periodEndDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        updatedDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.PayRunCalendarObject {
        try await self.contract.payRunCalendars.create(
            XeroPayrollNZContracts.API.PayRunCalendars.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroPayrollNZContracts.API.PayRunCalendars.Request.Create(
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
