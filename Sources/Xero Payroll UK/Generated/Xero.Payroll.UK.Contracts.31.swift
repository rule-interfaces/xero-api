public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Xero_Payroll_UK_Types

extension Xero.Payroll.UK.Path {
    public struct Employees: Sendable {
        package let contract: XeroPayrollUKContracts.API
    }
}

extension Xero.Payroll.UK.Path {
    public var employees: Xero.Payroll.UK.Path.Employees { .init(contract: contract) }
}

extension Xero.Payroll.UK.Path.Employees {
    public func list(filter: String? = nil, page: Int64? = nil) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.Employees {
        try await self.contract.employees.list(XeroPayrollUKContracts.API.Employees.Request.ListQuery(filter: filter, page: page))
    }

    public func create(
        title: String,
        firstName: String,
        lastName: String,
        dateOfBirth: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        address: Xero.Payroll.UK.Address,
        gender: XeroPayrollUKContracts.API.Employees.Request.Create.Gender,
        employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        email: String? = nil,
        phoneNumber: String? = nil,
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        payrollCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        updatedDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        niCategory: XeroPayrollUKContracts.API.Employees.Request.Create.NiCategory? = nil,
        niCategories: [Xero.Payroll.UK.NICategory]? = nil,
        nationalInsuranceNumber: String? = nil,
        isOffPayrollWorker: Bool? = nil,
        contracts: [Xero.Payroll.UK.Contracts]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EmployeeObject {
        try await self.contract.employees.create(
            XeroPayrollUKContracts.API.Employees.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroPayrollUKContracts.API.Employees.Request.Create(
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
}
