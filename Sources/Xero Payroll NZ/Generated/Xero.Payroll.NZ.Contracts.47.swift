public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_NZ_Types

extension Xero.Payroll.NZ.Path.Employee {
    public struct LeaveTypes: Sendable {
        package let contract: XeroPayrollNZContracts.API
        package let employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.NZ.Path.Employee {
    public var leaveTypes: Xero.Payroll.NZ.Path.Employee.LeaveTypes { .init(contract: contract, employeeId: employeeId) }
}

extension Xero.Payroll.NZ.Path.Employee.LeaveTypes {
    public func list() async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EmployeeLeaveTypes { try await self.contract.employees.leaveTypes.list(employeeId: self.employeeId) }

    public func create(
        _ headers: XeroPayrollNZContracts.API.Employees.LeaveTypes.Request.CreateHeaders,
        _ request: XeroPayrollNZContracts.API.Employees.LeaveTypes.Request.Create
    ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EmployeeLeaveTypeObject {
        try await self.contract.employees.leaveTypes.create(employeeId: self.employeeId, headers, request)
    }
}
