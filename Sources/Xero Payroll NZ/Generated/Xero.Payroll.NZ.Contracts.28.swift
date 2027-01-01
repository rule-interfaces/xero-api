public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Xero_Payroll_NZ_Types

extension Xero.Payroll.NZ.Path {
    public struct Employees: Sendable {
        package let contract: XeroPayrollNZContracts.API
    }
}

extension Xero.Payroll.NZ.Path {
    public var employees: Xero.Payroll.NZ.Path.Employees { .init(contract: contract) }
}

extension Xero.Payroll.NZ.Path.Employees {
    public func list(filter: String? = nil, page: Int64? = nil) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.Employees {
        try await self.contract.employees.list(XeroPayrollNZContracts.API.Employees.Request.ListQuery(filter: filter, page: page))
    }

    public func create(
        firstName: String,
        lastName: String,
        dateOfBirth: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        address: Xero.Payroll.NZ.Address,
        employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        title: String? = nil,
        email: String? = nil,
        gender: XeroPayrollNZContracts.API.Employees.Request.Create.Gender? = nil,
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
        try await self.contract.employees.create(
            XeroPayrollNZContracts.API.Employees.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroPayrollNZContracts.API.Employees.Request.Create(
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
}
