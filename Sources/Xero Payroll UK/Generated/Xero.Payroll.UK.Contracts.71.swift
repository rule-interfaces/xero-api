public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Xero_Payroll_UK_Types

extension Xero.Payroll.UK.Path.Timesheet {
    public struct Lines: Sendable {
        package let contract: XeroPayrollUKContracts.API
        package let timesheetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.UK.Path.Timesheet {
    public var lines: Xero.Payroll.UK.Path.Timesheet.Lines { .init(contract: contract, timesheetId: timesheetId) }
}

extension Xero.Payroll.UK.Path.Timesheet.Lines {
    public func create(
        date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        earningsRateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        numberOfUnits: Double,
        timesheetLineId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        trackingItemId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.TimesheetLineObject {
        try await self.contract.timesheets.lines.create(
            timesheetId: self.timesheetId,
            XeroPayrollUKContracts.API.Timesheets.Lines.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroPayrollUKContracts.API.Timesheets.Lines.Request.Create(
                date: date,
                earningsRateId: earningsRateId,
                numberOfUnits: numberOfUnits,
                timesheetLineId: timesheetLineId,
                trackingItemId: trackingItemId
            )
        )
    }
}
