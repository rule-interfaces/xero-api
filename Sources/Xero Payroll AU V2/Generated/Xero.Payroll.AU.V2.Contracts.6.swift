public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_AU_V2_Types

extension Xero.Payroll.AU.V2.Path {
    public struct Timesheet: Sendable {
        package let contract: XeroPayrollAUV2Contracts.API
        package let timesheetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.AU.V2.Path {
    public func timesheet(_ timesheetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Payroll.AU.V2.Path.Timesheet { .init(contract: contract, timesheetId: timesheetId) }
}

extension Xero.Payroll.AU.V2.Path.Timesheet {
    public func get() async throws(Xero.Payroll.AU.V2.Failure) -> Xero.Payroll.AU.V2.TimesheetObject { try await self.contract.timesheets.get(timesheetId: self.timesheetId) }

    public func delete() async throws(Xero.Payroll.AU.V2.Failure) -> Xero.Payroll.AU.V2.TimesheetLine { try await self.contract.timesheets.delete(timesheetId: self.timesheetId) }

    public func approve(idempotencyKey: String? = nil) async throws(Xero.Payroll.AU.V2.Failure) -> Xero.Payroll.AU.V2.TimesheetObject {
        try await self.contract.timesheets.approve(timesheetId: self.timesheetId, XeroPayrollAUV2Contracts.API.Timesheets.Request.ApproveHeaders(idempotencyKey: idempotencyKey))
    }

    public func revertToDraft(idempotencyKey: String? = nil) async throws(Xero.Payroll.AU.V2.Failure) -> Xero.Payroll.AU.V2.TimesheetObject {
        try await self.contract.timesheets.revertToDraft(timesheetId: self.timesheetId, XeroPayrollAUV2Contracts.API.Timesheets.Request.RevertToDraftHeaders(idempotencyKey: idempotencyKey))
    }
}
