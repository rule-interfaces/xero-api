public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_UK_Types

extension Xero.Payroll.UK.Path.Employee {
    public struct LeaveStep: Sendable {
        package let contract: XeroPayrollUKContracts.API
        package let employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let leaveId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.UK.Path.Employee {
    public func leave(_ leaveId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Payroll.UK.Path.Employee.LeaveStep { .init(contract: contract, employeeId: employeeId, leaveId: leaveId) }
}

extension Xero.Payroll.UK.Path.Employee.LeaveStep {
    public func get() async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EmployeeLeaveObject { try await self.contract.employees.leave.get(employeeId: self.employeeId, leaveId: self.leaveId) }

    public func update(
        _ headers: XeroPayrollUKContracts.API.Employees.Leave.Request.UpdateHeaders,
        _ request: XeroPayrollUKContracts.API.Employees.Leave.Request.Update
    ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EmployeeLeaveObject {
        try await self.contract.employees.leave.update(employeeId: self.employeeId, leaveId: self.leaveId, headers, request)
    }

    public func delete() async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EmployeeLeaveObject {
        try await self.contract.employees.leave.delete(employeeId: self.employeeId, leaveId: self.leaveId)
    }
}
