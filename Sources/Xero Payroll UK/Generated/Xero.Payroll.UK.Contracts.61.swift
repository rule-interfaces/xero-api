public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_UK_Types

extension Xero.Payroll.UK.Path.Employee {
    public struct SalaryAndWages: Sendable {
        package let contract: XeroPayrollUKContracts.API
        package let employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.UK.Path.Employee {
    public var salaryAndWages: Xero.Payroll.UK.Path.Employee.SalaryAndWages { .init(contract: contract, employeeId: employeeId) }
}

extension Xero.Payroll.UK.Path.Employee.SalaryAndWages {
    public func list(page: Int64? = nil) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.SalaryAndWages {
        try await self.contract.employees.salaryAndWages.list(employeeId: self.employeeId, XeroPayrollUKContracts.API.Employees.SalaryAndWages.Request.ListQuery(page: page))
    }

    public func create(
        _ headers: XeroPayrollUKContracts.API.Employees.SalaryAndWages.Request.CreateHeaders,
        _ request: XeroPayrollUKContracts.API.Employees.SalaryAndWages.Request.Create
    ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.SalaryAndWageObject {
        try await self.contract.employees.salaryAndWages.create(employeeId: self.employeeId, headers, request)
    }
}
