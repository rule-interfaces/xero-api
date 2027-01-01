public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Xero_Payroll_AU_V2_Types

extension Xero.Payroll.AU.V2.Path.Timesheet {
    public struct Lines: Sendable {
        package let contract: XeroPayrollAUV2Contracts.API
        package let timesheetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.AU.V2.Path.Timesheet {
    public var lines: Xero.Payroll.AU.V2.Path.Timesheet.Lines { .init(contract: contract, timesheetId: timesheetId) }
}

extension Xero.Payroll.AU.V2.Path.Timesheet.Lines {
    public func create(
        date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        earningsRateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        numberOfUnits: Double,
        timesheetLineId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        trackingItemId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Payroll.AU.V2.Failure) -> Xero.Payroll.AU.V2.TimesheetLineObject {
        try await self.contract.timesheets.lines.create(
            timesheetId: self.timesheetId,
            XeroPayrollAUV2Contracts.API.Timesheets.Lines.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroPayrollAUV2Contracts.API.Timesheets.Lines.Request.Create(
                date: date,
                earningsRateId: earningsRateId,
                numberOfUnits: numberOfUnits,
                timesheetLineId: timesheetLineId,
                trackingItemId: trackingItemId
            )
        )
    }
}
