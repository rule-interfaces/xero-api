public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_UK_Types

extension Xero.Payroll.UK.Path {
    public struct Timesheet: Sendable {
        package let contract: XeroPayrollUKContracts.API
        package let timesheetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.UK.Path {
    public func timesheet(_ timesheetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Payroll.UK.Path.Timesheet { .init(contract: contract, timesheetId: timesheetId) }
}

extension Xero.Payroll.UK.Path.Timesheet {
    public func get() async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.TimesheetObject { try await self.contract.timesheets.get(timesheetId: self.timesheetId) }

    public func delete() async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.TimesheetLine { try await self.contract.timesheets.delete(timesheetId: self.timesheetId) }

    public func approve(idempotencyKey: String? = nil) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.TimesheetObject {
        try await self.contract.timesheets.approve(timesheetId: self.timesheetId, XeroPayrollUKContracts.API.Timesheets.Request.ApproveHeaders(idempotencyKey: idempotencyKey))
    }

    public func revertToDraft(idempotencyKey: String? = nil) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.TimesheetObject {
        try await self.contract.timesheets.revertToDraft(timesheetId: self.timesheetId, XeroPayrollUKContracts.API.Timesheets.Request.RevertToDraftHeaders(idempotencyKey: idempotencyKey))
    }
}
