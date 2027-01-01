public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Xero_Payroll_NZ_Types

extension Xero.Payroll.NZ.Path {
    public struct PayRuns: Sendable {
        package let contract: XeroPayrollNZContracts.API
    }
}

extension Xero.Payroll.NZ.Path {
    public var payRuns: Xero.Payroll.NZ.Path.PayRuns { .init(contract: contract) }
}

extension Xero.Payroll.NZ.Path.PayRuns {
    public func list(page: Int64? = nil, status: XeroPayrollNZContracts.API.PayRuns.Request.ListQuery.Status? = nil) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.PayRuns {
        try await self.contract.payRuns.list(XeroPayrollNZContracts.API.PayRuns.Request.ListQuery(page: page, status: status))
    }

    public func create(
        payRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        payrollCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        periodStartDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        periodEndDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        paymentDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        totalCost: Double? = nil,
        totalPay: Double? = nil,
        payRunStatus: XeroPayrollNZContracts.API.PayRuns.Request.Create.PayRunStatus? = nil,
        payRunType: XeroPayrollNZContracts.API.PayRuns.Request.Create.PayRunType? = nil,
        calendarType: XeroPayrollNZContracts.API.PayRuns.Request.Create.CalendarType? = nil,
        postedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        paySlips: [Xero.Payroll.NZ.PaySlip]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.PayRunObject {
        try await self.contract.payRuns.create(
            XeroPayrollNZContracts.API.PayRuns.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroPayrollNZContracts.API.PayRuns.Request.Create(
                payRunId: payRunId,
                payrollCalendarId: payrollCalendarId,
                periodStartDate: periodStartDate,
                periodEndDate: periodEndDate,
                paymentDate: paymentDate,
                totalCost: totalCost,
                totalPay: totalPay,
                payRunStatus: payRunStatus,
                payRunType: payRunType,
                calendarType: calendarType,
                postedDateTime: postedDateTime,
                paySlips: paySlips
            )
        )
    }
}
