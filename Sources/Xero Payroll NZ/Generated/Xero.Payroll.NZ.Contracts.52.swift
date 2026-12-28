public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_NZ_Types

extension Xero.Payroll.NZ.Path.Employee {
    public struct SalaryAndWages: Sendable {
        package let contract: XeroPayrollNZContracts.API
        package let employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.NZ.Path.Employee {
    public var salaryAndWages: Xero.Payroll.NZ.Path.Employee.SalaryAndWages { .init(contract: contract, employeeId: employeeId) }
}

extension Xero.Payroll.NZ.Path.Employee.SalaryAndWages {
    public func list(page: Int64? = nil) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.SalaryAndWages {
        try await self.contract.employees.salaryAndWages.list(employeeId: self.employeeId, XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request.ListQuery(page: page))
    }

    public func create(
        _ headers: XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request.CreateHeaders,
        _ request: XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request.Create
    ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.SalaryAndWageObject {
        try await self.contract.employees.salaryAndWages.create(employeeId: self.employeeId, headers, request)
    }
}
