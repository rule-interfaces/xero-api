public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_NZ_Types

extension Xero.Payroll.NZ.Path.Employee {
    public struct Tax: Sendable {
        package let contract: XeroPayrollNZContracts.API
        package let employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.NZ.Path.Employee {
    public var tax: Xero.Payroll.NZ.Path.Employee.Tax { .init(contract: contract, employeeId: employeeId) }
}

extension Xero.Payroll.NZ.Path.Employee.Tax {
    public func get() async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EmployeeTaxObject { try await self.contract.employees.tax.get(employeeId: self.employeeId) }

    public func update(
        _ headers: XeroPayrollNZContracts.API.Employees.Tax.Request.UpdateHeaders,
        _ request: XeroPayrollNZContracts.API.Employees.Tax.Request.Update
    ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EmployeeTaxObject {
        try await self.contract.employees.tax.update(employeeId: self.employeeId, headers, request)
    }
}
