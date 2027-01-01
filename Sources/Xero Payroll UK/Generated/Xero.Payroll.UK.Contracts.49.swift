public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Xero_Payroll_UK_Types

extension Xero.Payroll.UK.Path {
    public struct Employee: Sendable {
        package let contract: XeroPayrollUKContracts.API
        package let employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.UK.Path {
    public func employee(_ employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Payroll.UK.Path.Employee { .init(contract: contract, employeeId: employeeId) }
}

extension Xero.Payroll.UK.Path.Employee {
    public func get() async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EmployeeObject { try await self.contract.employees.get(employeeId: self.employeeId) }

    public func update(
        title: String,
        firstName: String,
        lastName: String,
        dateOfBirth: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        address: Xero.Payroll.UK.Address,
        gender: XeroPayrollUKContracts.API.Employees.Request.Update.Gender,
        employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        email: String? = nil,
        phoneNumber: String? = nil,
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        payrollCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        updatedDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        niCategory: XeroPayrollUKContracts.API.Employees.Request.Update.NiCategory? = nil,
        niCategories: [Xero.Payroll.UK.NICategory]? = nil,
        nationalInsuranceNumber: String? = nil,
        isOffPayrollWorker: Bool? = nil,
        contracts: [Xero.Payroll.UK.Contracts]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EmployeeObject {
        try await self.contract.employees.update(
            employeeId: self.employeeId,
            XeroPayrollUKContracts.API.Employees.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            XeroPayrollUKContracts.API.Employees.Request.Update(
                title: title,
                firstName: firstName,
                lastName: lastName,
                dateOfBirth: dateOfBirth,
                address: address,
                gender: gender,
                employeeId: employeeId,
                email: email,
                phoneNumber: phoneNumber,
                startDate: startDate,
                endDate: endDate,
                payrollCalendarId: payrollCalendarId,
                updatedDateUtc: updatedDateUtc,
                createdDateUtc: createdDateUtc,
                niCategory: niCategory,
                niCategories: niCategories,
                nationalInsuranceNumber: nationalInsuranceNumber,
                isOffPayrollWorker: isOffPayrollWorker,
                contracts: contracts
            )
        )
    }

    public func employment(
        payrollCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        employeeNumber: String,
        niCategories: [Xero.Payroll.UK.NICategory],
        niCategory: XeroPayrollUKContracts.API.Employees.Request.Employment.NiCategory? = nil,
        contracts: [Xero.Payroll.UK.Contracts]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EmploymentObject {
        try await self.contract.employees.employment(
            employeeId: self.employeeId,
            XeroPayrollUKContracts.API.Employees.Request.EmploymentHeaders(idempotencyKey: idempotencyKey),
            XeroPayrollUKContracts.API.Employees.Request.Employment(
                payrollCalendarId: payrollCalendarId,
                startDate: startDate,
                employeeNumber: employeeNumber,
                niCategories: niCategories,
                niCategory: niCategory,
                contracts: contracts
            )
        )
    }

    public func paytemplateearnings(
        _ headers: XeroPayrollUKContracts.API.Employees.Request.PaytemplateearningsHeaders,
        _ request: [Xero.Payroll.UK.EarningsTemplate]
    ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EmployeePayTemplates {
        try await self.contract.employees.paytemplateearnings(employeeId: self.employeeId, headers, request)
    }
}
