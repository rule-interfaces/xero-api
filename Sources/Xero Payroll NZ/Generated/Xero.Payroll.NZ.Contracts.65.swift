public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Xero_Payroll_NZ_Types

extension Xero.Payroll.NZ.Path.Timesheet {
    public struct TimesheetLine: Sendable {
        package let contract: XeroPayrollNZContracts.API
        package let timesheetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let timesheetLineId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.NZ.Path.Timesheet {
    public func timesheetLine(_ timesheetLineId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Payroll.NZ.Path.Timesheet.TimesheetLine {
        .init(contract: contract, timesheetId: timesheetId, timesheetLineId: timesheetLineId)
    }
}

extension Xero.Payroll.NZ.Path.Timesheet.TimesheetLine {
    public func update(
        date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        earningsRateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        numberOfUnits: Double,
        timesheetLineId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        trackingItemId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.TimesheetLineObject {
        try await self.contract.timesheets.lines.update(
            timesheetId: self.timesheetId,
            timesheetLineId: self.timesheetLineId,
            XeroPayrollNZContracts.API.Timesheets.Lines.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            XeroPayrollNZContracts.API.Timesheets.Lines.Request.Update(
                date: date,
                earningsRateId: earningsRateId,
                numberOfUnits: numberOfUnits,
                timesheetLineId: timesheetLineId,
                trackingItemId: trackingItemId
            )
        )
    }

    public func delete() async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.TimesheetLine {
        try await self.contract.timesheets.lines.delete(timesheetId: self.timesheetId, timesheetLineId: self.timesheetLineId)
    }
}
