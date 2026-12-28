public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_NZ_Types

extension Xero.Payroll.NZ.Path {
    public struct Timesheet: Sendable {
        package let contract: XeroPayrollNZContracts.API
        package let timesheetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.NZ.Path {
    public func timesheet(_ timesheetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Payroll.NZ.Path.Timesheet { .init(contract: contract, timesheetId: timesheetId) }
}

extension Xero.Payroll.NZ.Path.Timesheet {
    public func get() async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.TimesheetObject { try await self.contract.timesheets.get(timesheetId: self.timesheetId) }

    public func delete() async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.TimesheetLine { try await self.contract.timesheets.delete(timesheetId: self.timesheetId) }

    public func approve(idempotencyKey: String? = nil) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.TimesheetObject {
        try await self.contract.timesheets.approve(timesheetId: self.timesheetId, XeroPayrollNZContracts.API.Timesheets.Request.ApproveHeaders(idempotencyKey: idempotencyKey))
    }

    public func revertToDraft(idempotencyKey: String? = nil) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.TimesheetObject {
        try await self.contract.timesheets.revertToDraft(timesheetId: self.timesheetId, XeroPayrollNZContracts.API.Timesheets.Request.RevertToDraftHeaders(idempotencyKey: idempotencyKey))
    }
}
