public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Xero_Payroll_AU_V2_Types

extension Xero.Payroll.AU.V2.Path {
    public struct Timesheets: Sendable {
        package let contract: XeroPayrollAUV2Contracts.API
    }
}

extension Xero.Payroll.AU.V2.Path {
    public var timesheets: Xero.Payroll.AU.V2.Path.Timesheets { .init(contract: contract) }
}

extension Xero.Payroll.AU.V2.Path.Timesheets {
    public func list(
        page: Int64? = nil,
        filter: String? = nil,
        status: String? = nil,
        startDate: String? = nil,
        endDate: String? = nil,
        sort: String? = nil
    ) async throws(Xero.Payroll.AU.V2.Failure) -> Xero.Payroll.AU.V2.Timesheets {
        try await self.contract.timesheets.list(
            XeroPayrollAUV2Contracts.API.Timesheets.Request.ListQuery(page: page, filter: filter, status: status, startDate: startDate, endDate: endDate, sort: sort)
        )
    }

    public func create(
        payrollCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        timesheetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        status: XeroPayrollAUV2Contracts.API.Timesheets.Request.Create.Status? = nil,
        totalHours: Double? = nil,
        updatedDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        timesheetLines: [Xero.Payroll.AU.V2.TimesheetLine]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Payroll.AU.V2.Failure) -> Xero.Payroll.AU.V2.TimesheetObject {
        try await self.contract.timesheets.create(
            XeroPayrollAUV2Contracts.API.Timesheets.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroPayrollAUV2Contracts.API.Timesheets.Request.Create(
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
