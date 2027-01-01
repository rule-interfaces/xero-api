public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Xero_Payroll_NZ_Types

extension Xero.Payroll.NZ.Path {
    public struct Employee: Sendable {
        package let contract: XeroPayrollNZContracts.API
        package let employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.NZ.Path {
    public func employee(_ employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Payroll.NZ.Path.Employee { .init(contract: contract, employeeId: employeeId) }
}

extension Xero.Payroll.NZ.Path.Employee {
    public func get() async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EmployeeObject { try await self.contract.employees.get(employeeId: self.employeeId) }

    public func update(
        firstName: String,
        lastName: String,
        dateOfBirth: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        address: Xero.Payroll.NZ.Address,
        employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        title: String? = nil,
        email: String? = nil,
        gender: XeroPayrollNZContracts.API.Employees.Request.Update.Gender? = nil,
        phoneNumber: String? = nil,
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        payrollCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        updatedDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        jobTitle: String? = nil,
        engagementType: String? = nil,
        fixedTermEndDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EmployeeObject {
        try await self.contract.employees.update(
            employeeId: self.employeeId,
            XeroPayrollNZContracts.API.Employees.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            XeroPayrollNZContracts.API.Employees.Request.Update(
                firstName: firstName,
                lastName: lastName,
                dateOfBirth: dateOfBirth,
                address: address,
                employeeId: employeeId,
                title: title,
                email: email,
                gender: gender,
                phoneNumber: phoneNumber,
                startDate: startDate,
                endDate: endDate,
                payrollCalendarId: payrollCalendarId,
                updatedDateUtc: updatedDateUtc,
                createdDateUtc: createdDateUtc,
                jobTitle: jobTitle,
                engagementType: engagementType,
                fixedTermEndDate: fixedTermEndDate
            )
        )
    }

    public func employment(
        payrollCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        engagementType: String,
        payRunCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        fixedTermEndDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EmploymentObject {
        try await self.contract.employees.employment(
            employeeId: self.employeeId,
            XeroPayrollNZContracts.API.Employees.Request.EmploymentHeaders(idempotencyKey: idempotencyKey),
            XeroPayrollNZContracts.API.Employees.Request.Employment(
                payrollCalendarId: payrollCalendarId,
                startDate: startDate,
                engagementType: engagementType,
                payRunCalendarId: payRunCalendarId,
                fixedTermEndDate: fixedTermEndDate
            )
        )
    }

    public func leaveSetup(
        includeHolidayPay: Bool? = nil,
        holidayPayOpeningBalance: Double? = nil,
        annualLeaveOpeningBalance: Double? = nil,
        negativeAnnualLeaveBalancePaidAmount: Double? = nil,
        sickLeaveToAccrueAnnually: Double? = nil,
        sickLeaveMaximumToAccrue: Double? = nil,
        sickLeaveOpeningBalance: Double? = nil,
        sickLeaveScheduleOfAccrual: String? = nil,
        sickLeaveAnniversaryDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        annualLeaveAnniversaryDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EmployeeLeaveSetupObject {
        try await self.contract.employees.leaveSetup(
            employeeId: self.employeeId,
            XeroPayrollNZContracts.API.Employees.Request.LeaveSetupHeaders(idempotencyKey: idempotencyKey),
            XeroPayrollNZContracts.API.Employees.Request.LeaveSetup(
                includeHolidayPay: includeHolidayPay,
                holidayPayOpeningBalance: holidayPayOpeningBalance,
                annualLeaveOpeningBalance: annualLeaveOpeningBalance,
                negativeAnnualLeaveBalancePaidAmount: negativeAnnualLeaveBalancePaidAmount,
                sickLeaveToAccrueAnnually: sickLeaveToAccrueAnnually,
                sickLeaveMaximumToAccrue: sickLeaveMaximumToAccrue,
                sickLeaveOpeningBalance: sickLeaveOpeningBalance,
                sickLeaveScheduleOfAccrual: sickLeaveScheduleOfAccrual,
                sickLeaveAnniversaryDate: sickLeaveAnniversaryDate,
                annualLeaveAnniversaryDate: annualLeaveAnniversaryDate
            )
        )
    }

    public func payTemplateEarnings(
        _ headers: XeroPayrollNZContracts.API.Employees.Request.PayTemplateEarningsHeaders,
        _ request: [Xero.Payroll.NZ.EarningsTemplate]
    ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EmployeeEarningsTemplates {
        try await self.contract.employees.payTemplateEarnings(employeeId: self.employeeId, headers, request)
    }
}
