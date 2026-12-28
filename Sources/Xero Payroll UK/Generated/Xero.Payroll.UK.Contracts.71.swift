public import Coder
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
        _ headers: XeroPayrollUKContracts.API.Timesheets.Lines.Request.CreateHeaders,
        _ request: XeroPayrollUKContracts.API.Timesheets.Lines.Request.Create
    ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.TimesheetLineObject {
        try await self.contract.timesheets.lines.create(timesheetId: self.timesheetId, headers, request)
    }
}
