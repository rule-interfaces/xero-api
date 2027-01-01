public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Xero_Payroll_UK_Types

extension Xero.Payroll.UK.Path {
    public struct Timesheets: Sendable {
        package let contract: XeroPayrollUKContracts.API
    }
}

extension Xero.Payroll.UK.Path {
    public var timesheets: Xero.Payroll.UK.Path.Timesheets { .init(contract: contract) }
}

extension Xero.Payroll.UK.Path.Timesheets {
    public func list(
        page: Int64? = nil,
        filter: String? = nil,
        status: String? = nil,
        startDate: String? = nil,
        endDate: String? = nil,
        sort: String? = nil
    ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.Timesheets {
        try await self.contract.timesheets.list(XeroPayrollUKContracts.API.Timesheets.Request.ListQuery(page: page, filter: filter, status: status, startDate: startDate, endDate: endDate, sort: sort))
    }

    public func create(
        payrollCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        timesheetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        status: XeroPayrollUKContracts.API.Timesheets.Request.Create.Status? = nil,
        totalHours: Double? = nil,
        updatedDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        timesheetLines: [Xero.Payroll.UK.TimesheetLine]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.TimesheetObject {
        try await self.contract.timesheets.create(
            XeroPayrollUKContracts.API.Timesheets.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroPayrollUKContracts.API.Timesheets.Request.Create(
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
