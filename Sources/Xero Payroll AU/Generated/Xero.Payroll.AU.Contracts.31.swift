public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_AU_Types

extension Xero.Payroll.AU.Path {
    public struct Timesheet: Sendable {
        package let contract: XeroPayrollAUContracts.API
        package let timesheetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.AU.Path {
    public func timesheet(_ timesheetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Payroll.AU.Path.Timesheet { .init(contract: contract, timesheetId: timesheetId) }
}

extension Xero.Payroll.AU.Path.Timesheet {
    public func get() async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.TimesheetObject { try await self.contract.timesheets.get(timesheetId: self.timesheetId) }

    public func update(
        _ headers: XeroPayrollAUContracts.API.Timesheets.Request.UpdateHeaders,
        _ request: [Xero.Payroll.AU.Timesheet]
    ) async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.Timesheets {
        try await self.contract.timesheets.update(timesheetId: self.timesheetId, headers, request)
    }
}
