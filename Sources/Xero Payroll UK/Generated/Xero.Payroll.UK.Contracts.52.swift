public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_UK_Types

extension Xero.Payroll.UK.Path.Employee {
    public struct Leave: Sendable {
        package let contract: XeroPayrollUKContracts.API
        package let employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.UK.Path.Employee {
    public var leave: Xero.Payroll.UK.Path.Employee.Leave { .init(contract: contract, employeeId: employeeId) }
}

extension Xero.Payroll.UK.Path.Employee.Leave {
    public func list() async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EmployeeLeaves { try await self.contract.employees.leave.list(employeeId: self.employeeId) }

    public func create(
        _ headers: XeroPayrollUKContracts.API.Employees.Leave.Request.CreateHeaders,
        _ request: XeroPayrollUKContracts.API.Employees.Leave.Request.Create
    ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EmployeeLeaveObject {
        try await self.contract.employees.leave.create(employeeId: self.employeeId, headers, request)
    }
}
