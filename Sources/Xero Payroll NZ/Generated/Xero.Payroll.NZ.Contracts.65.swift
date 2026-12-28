public import Coder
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
        _ headers: XeroPayrollNZContracts.API.Timesheets.Lines.Request.UpdateHeaders,
        _ request: XeroPayrollNZContracts.API.Timesheets.Lines.Request.Update
    ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.TimesheetLineObject {
        try await self.contract.timesheets.lines.update(timesheetId: self.timesheetId, timesheetLineId: self.timesheetLineId, headers, request)
    }

    public func delete() async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.TimesheetLine {
        try await self.contract.timesheets.lines.delete(timesheetId: self.timesheetId, timesheetLineId: self.timesheetLineId)
    }
}
