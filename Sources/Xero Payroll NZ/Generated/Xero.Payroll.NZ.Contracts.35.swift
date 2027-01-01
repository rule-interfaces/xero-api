public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Xero_Payroll_NZ_Types

extension Xero.Payroll.NZ.Path {
    public struct Timesheets: Sendable {
        package let contract: XeroPayrollNZContracts.API
    }
}

extension Xero.Payroll.NZ.Path {
    public var timesheets: Xero.Payroll.NZ.Path.Timesheets { .init(contract: contract) }
}

extension Xero.Payroll.NZ.Path.Timesheets {
    public func list(
        page: Int64? = nil,
        filter: String? = nil,
        status: String? = nil,
        startDate: String? = nil,
        endDate: String? = nil,
        sort: String? = nil
    ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.Timesheets {
        try await self.contract.timesheets.list(XeroPayrollNZContracts.API.Timesheets.Request.ListQuery(page: page, filter: filter, status: status, startDate: startDate, endDate: endDate, sort: sort))
    }

    public func create(
        payrollCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        timesheetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        status: XeroPayrollNZContracts.API.Timesheets.Request.Create.Status? = nil,
        totalHours: Double? = nil,
        updatedDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        timesheetLines: [Xero.Payroll.NZ.TimesheetLine]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.TimesheetObject {
        try await self.contract.timesheets.create(
            XeroPayrollNZContracts.API.Timesheets.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroPayrollNZContracts.API.Timesheets.Request.Create(
                payrollCalendarId: payrollCalendarId,
                employeeId: employeeId,
                startDate: startDate,
                endDate: endDate,
                timesheetId: timesheetId,
                status: status,
                totalHours: totalHours,
                updatedDateUtc: updatedDateUtc,
                timesheetLines: timesheetLines
            )
        )
    }
}
