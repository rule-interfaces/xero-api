public import Coder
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
        _ headers: XeroPayrollNZContracts.API.Timesheets.Lines.Request.CreateHeaders,
        _ request: XeroPayrollNZContracts.API.Timesheets.Lines.Request.Create
    ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.TimesheetLineObject {
        try await self.contract.timesheets.lines.create(timesheetId: self.timesheetId, headers, request)
    }
}
