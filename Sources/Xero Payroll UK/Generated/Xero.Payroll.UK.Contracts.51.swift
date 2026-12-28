public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_UK_Types

extension Xero.Payroll.UK.Path.Employee {
    public struct Ukopeningbalances: Sendable {
        package let contract: XeroPayrollUKContracts.API
        package let employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.UK.Path.Employee {
    public var ukopeningbalances: Xero.Payroll.UK.Path.Employee.Ukopeningbalances { .init(contract: contract, employeeId: employeeId) }
}

extension Xero.Payroll.UK.Path.Employee.Ukopeningbalances {
    public func get() async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EmployeeOpeningBalancesObject { try await self.contract.employees.ukopeningbalances.get(employeeId: self.employeeId) }

    public func create(
        _ headers: XeroPayrollUKContracts.API.Employees.Ukopeningbalances.Request.CreateHeaders,
        _ request: XeroPayrollUKContracts.API.Employees.Ukopeningbalances.Request.Create
    ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EmployeeOpeningBalancesObject {
        try await self.contract.employees.ukopeningbalances.create(employeeId: self.employeeId, headers, request)
    }

    public func update(
        _ headers: XeroPayrollUKContracts.API.Employees.Ukopeningbalances.Request.UpdateHeaders,
        _ request: XeroPayrollUKContracts.API.Employees.Ukopeningbalances.Request.Update
    ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EmployeeOpeningBalancesObject {
        try await self.contract.employees.ukopeningbalances.update(employeeId: self.employeeId, headers, request)
    }
}
