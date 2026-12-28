public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_NZ_Types

extension Xero.Payroll.NZ.Path.Employee {
    public struct SalaryAndWagesStep: Sendable {
        package let contract: XeroPayrollNZContracts.API
        package let employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let salaryAndWagesId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.NZ.Path.Employee {
    public func salaryAndWages(_ salaryAndWagesId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Payroll.NZ.Path.Employee.SalaryAndWagesStep {
        .init(contract: contract, employeeId: employeeId, salaryAndWagesId: salaryAndWagesId)
    }
}

extension Xero.Payroll.NZ.Path.Employee.SalaryAndWagesStep {
    public func get() async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.SalaryAndWages {
        try await self.contract.employees.salaryAndWages.get(employeeId: self.employeeId, salaryAndWagesId: self.salaryAndWagesId)
    }

    public func update(
        _ headers: XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request.UpdateHeaders,
        _ request: XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request.Update
    ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.SalaryAndWageObject {
        try await self.contract.employees.salaryAndWages.update(employeeId: self.employeeId, salaryAndWagesId: self.salaryAndWagesId, headers, request)
    }

    public func delete() async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.SalaryAndWageObject {
        try await self.contract.employees.salaryAndWages.delete(employeeId: self.employeeId, salaryAndWagesId: self.salaryAndWagesId)
    }
}
