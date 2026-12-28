public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_NZ_Types

extension Xero.Payroll.NZ.Path.Employee {
    public struct LeaveStep: Sendable {
        package let contract: XeroPayrollNZContracts.API
        package let employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let leaveId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.NZ.Path.Employee {
    public func leave(_ leaveId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Payroll.NZ.Path.Employee.LeaveStep { .init(contract: contract, employeeId: employeeId, leaveId: leaveId) }
}

extension Xero.Payroll.NZ.Path.Employee.LeaveStep {
    public func update(
        _ headers: XeroPayrollNZContracts.API.Employees.Leave.Request.UpdateHeaders,
        _ request: XeroPayrollNZContracts.API.Employees.Leave.Request.Update
    ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EmployeeLeaveObject {
        try await self.contract.employees.leave.update(employeeId: self.employeeId, leaveId: self.leaveId, headers, request)
    }

    public func delete() async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EmployeeLeaveObject {
        try await self.contract.employees.leave.delete(employeeId: self.employeeId, leaveId: self.leaveId)
    }
}
