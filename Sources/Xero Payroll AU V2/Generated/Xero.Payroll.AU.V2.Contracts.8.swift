public import Coder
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
        _ headers: XeroPayrollAUV2Contracts.API.Timesheets.Lines.Request.UpdateHeaders,
        _ request: XeroPayrollAUV2Contracts.API.Timesheets.Lines.Request.Update
    ) async throws(Xero.Payroll.AU.V2.Failure) -> Xero.Payroll.AU.V2.TimesheetLineObject {
        try await self.contract.timesheets.lines.update(timesheetId: self.timesheetId, timesheetLineId: self.timesheetLineId, headers, request)
    }

    public func delete() async throws(Xero.Payroll.AU.V2.Failure) -> Xero.Payroll.AU.V2.TimesheetLine {
        try await self.contract.timesheets.lines.delete(timesheetId: self.timesheetId, timesheetLineId: self.timesheetLineId)
    }
}
