public import Coder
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
        _ headers: XeroPayrollAUV2Contracts.API.Timesheets.Lines.Request.CreateHeaders,
        _ request: XeroPayrollAUV2Contracts.API.Timesheets.Lines.Request.Create
    ) async throws(Xero.Payroll.AU.V2.Failure) -> Xero.Payroll.AU.V2.TimesheetLineObject {
        try await self.contract.timesheets.lines.create(timesheetId: self.timesheetId, headers, request)
    }
}
