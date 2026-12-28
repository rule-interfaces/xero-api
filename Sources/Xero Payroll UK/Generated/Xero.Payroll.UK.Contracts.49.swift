public import Coder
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
        _ headers: XeroPayrollUKContracts.API.Employees.Request.UpdateHeaders,
        _ request: XeroPayrollUKContracts.API.Employees.Request.Update
    ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EmployeeObject {
        try await self.contract.employees.update(employeeId: self.employeeId, headers, request)
    }

    public func employment(
        _ headers: XeroPayrollUKContracts.API.Employees.Request.EmploymentHeaders,
        _ request: XeroPayrollUKContracts.API.Employees.Request.Employment
    ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EmploymentObject {
        try await self.contract.employees.employment(employeeId: self.employeeId, headers, request)
    }

    public func paytemplateearnings(
        _ headers: XeroPayrollUKContracts.API.Employees.Request.PaytemplateearningsHeaders,
        _ request: [Xero.Payroll.UK.EarningsTemplate]
    ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EmployeePayTemplates {
        try await self.contract.employees.paytemplateearnings(employeeId: self.employeeId, headers, request)
    }
}
