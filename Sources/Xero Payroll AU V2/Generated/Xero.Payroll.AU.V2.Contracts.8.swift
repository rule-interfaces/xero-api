public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Xero_Payroll_AU_V2_Types

extension Xero.Payroll.AU.V2.Path.Timesheet {
    public struct TimesheetLine: Sendable {
        package let contract: XeroPayrollAUV2Contracts.API
        package let timesheetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let timesheetLineId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.AU.V2.Path.Timesheet {
    public func timesheetLine(_ timesheetLineId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Payroll.AU.V2.Path.Timesheet.TimesheetLine {
        .init(contract: contract, timesheetId: timesheetId, timesheetLineId: timesheetLineId)
    }
}

extension Xero.Payroll.AU.V2.Path.Timesheet.TimesheetLine {
    public func update(
        date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        earningsRateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        numberOfUnits: Double,
        timesheetLineId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        trackingItemId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Payroll.AU.V2.Failure) -> Xero.Payroll.AU.V2.TimesheetLineObject {
        try await self.contract.timesheets.lines.update(
            timesheetId: self.timesheetId,
            timesheetLineId: self.timesheetLineId,
            XeroPayrollAUV2Contracts.API.Timesheets.Lines.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            XeroPayrollAUV2Contracts.API.Timesheets.Lines.Request.Update(
                date: date,
                earningsRateId: earningsRateId,
                numberOfUnits: numberOfUnits,
                timesheetLineId: timesheetLineId,
                trackingItemId: trackingItemId
            )
        )
    }

    public func delete() async throws(Xero.Payroll.AU.V2.Failure) -> Xero.Payroll.AU.V2.TimesheetLine {
        try await self.contract.timesheets.lines.delete(timesheetId: self.timesheetId, timesheetLineId: self.timesheetLineId)
    }
}
