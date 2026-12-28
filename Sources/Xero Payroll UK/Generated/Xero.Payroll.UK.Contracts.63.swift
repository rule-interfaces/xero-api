public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_UK_Types

extension Xero.Payroll.UK.Path.Employee {
    public struct SalaryAndWagesStep: Sendable {
        package let contract: XeroPayrollUKContracts.API
        package let employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let salaryAndWagesId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.UK.Path.Employee {
    public func salaryAndWages(_ salaryAndWagesId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Payroll.UK.Path.Employee.SalaryAndWagesStep {
        .init(contract: contract, employeeId: employeeId, salaryAndWagesId: salaryAndWagesId)
    }
}

extension Xero.Payroll.UK.Path.Employee.SalaryAndWagesStep {
    public func get() async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.SalaryAndWages {
        try await self.contract.employees.salaryAndWages.get(employeeId: self.employeeId, salaryAndWagesId: self.salaryAndWagesId)
    }

    public func update(
        _ headers: XeroPayrollUKContracts.API.Employees.SalaryAndWages.Request.UpdateHeaders,
        _ request: XeroPayrollUKContracts.API.Employees.SalaryAndWages.Request.Update
    ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.SalaryAndWageObject {
        try await self.contract.employees.salaryAndWages.update(employeeId: self.employeeId, salaryAndWagesId: self.salaryAndWagesId, headers, request)
    }

    public func delete() async throws(Xero.Payroll.UK.Failure) { try await self.contract.employees.salaryAndWages.delete(employeeId: self.employeeId, salaryAndWagesId: self.salaryAndWagesId) }
}
