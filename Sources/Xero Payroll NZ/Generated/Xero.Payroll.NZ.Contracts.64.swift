public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Xero_Payroll_NZ_Types

extension Xero.Payroll.NZ.Path.Timesheet {
    public struct Lines: Sendable {
        package let contract: XeroPayrollNZContracts.API
        package let timesheetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.NZ.Path.Timesheet {
    public var lines: Xero.Payroll.NZ.Path.Timesheet.Lines { .init(contract: contract, timesheetId: timesheetId) }
}

extension Xero.Payroll.NZ.Path.Timesheet.Lines {
    public func create(
        date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        earningsRateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        numberOfUnits: Double,
        timesheetLineId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        trackingItemId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.TimesheetLineObject {
        try await self.contract.timesheets.lines.create(
            timesheetId: self.timesheetId,
            XeroPayrollNZContracts.API.Timesheets.Lines.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroPayrollNZContracts.API.Timesheets.Lines.Request.Create(
                date: date,
                earningsRateId: earningsRateId,
                numberOfUnits: numberOfUnits,
                timesheetLineId: timesheetLineId,
                trackingItemId: trackingItemId
            )
        )
    }
}
