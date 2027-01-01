public import Coder
public import IETF_RFC_3339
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
        leaveTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        description: String,
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        leaveId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        periods: [Xero.Payroll.UK.LeavePeriod]? = nil,
        updatedDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EmployeeLeaveObject {
        try await self.contract.employees.leave.update(
            employeeId: self.employeeId,
            leaveId: self.leaveId,
            XeroPayrollUKContracts.API.Employees.Leave.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            XeroPayrollUKContracts.API.Employees.Leave.Request.Update(
                leaveTypeId: leaveTypeId,
                description: description,
                startDate: startDate,
                endDate: endDate,
                leaveId: leaveId,
                periods: periods,
                updatedDateUtc: updatedDateUtc
            )
        )
    }

    public func delete() async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EmployeeLeaveObject {
        try await self.contract.employees.leave.delete(employeeId: self.employeeId, leaveId: self.leaveId)
    }
}
