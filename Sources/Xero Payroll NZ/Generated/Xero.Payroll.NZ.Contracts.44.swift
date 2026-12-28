public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_NZ_Types

extension Xero.Payroll.NZ.Path.Employee {
    public struct Leave: Sendable {
        package let contract: XeroPayrollNZContracts.API
        package let employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.NZ.Path.Employee {
    public var leave: Xero.Payroll.NZ.Path.Employee.Leave { .init(contract: contract, employeeId: employeeId) }
}

extension Xero.Payroll.NZ.Path.Employee.Leave {
    public func list() async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EmployeeLeaves { try await self.contract.employees.leave.list(employeeId: self.employeeId) }

    public func create(
        _ headers: XeroPayrollNZContracts.API.Employees.Leave.Request.CreateHeaders,
        _ request: XeroPayrollNZContracts.API.Employees.Leave.Request.Create
    ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EmployeeLeaveObject {
        try await self.contract.employees.leave.create(employeeId: self.employeeId, headers, request)
    }
}
