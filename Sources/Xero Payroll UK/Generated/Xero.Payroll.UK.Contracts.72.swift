public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_UK_Types

extension Xero.Payroll.UK.Path.Timesheet {
    public struct TimesheetLine: Sendable {
        package let contract: XeroPayrollUKContracts.API
        package let timesheetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let timesheetLineId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.UK.Path.Timesheet {
    public func timesheetLine(_ timesheetLineId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Payroll.UK.Path.Timesheet.TimesheetLine {
        .init(contract: contract, timesheetId: timesheetId, timesheetLineId: timesheetLineId)
    }
}

extension Xero.Payroll.UK.Path.Timesheet.TimesheetLine {
    public func update(
        _ headers: XeroPayrollUKContracts.API.Timesheets.Lines.Request.UpdateHeaders,
        _ request: XeroPayrollUKContracts.API.Timesheets.Lines.Request.Update
    ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.TimesheetLineObject {
        try await self.contract.timesheets.lines.update(timesheetId: self.timesheetId, timesheetLineId: self.timesheetLineId, headers, request)
    }

    public func delete() async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.TimesheetLine {
        try await self.contract.timesheets.lines.delete(timesheetId: self.timesheetId, timesheetLineId: self.timesheetLineId)
    }
}
