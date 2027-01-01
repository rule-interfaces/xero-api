public import Coder
public import IETF_RFC_3339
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
        leaveTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        description: String,
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        leaveId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        periods: [Xero.Payroll.NZ.LeavePeriod]? = nil,
        updatedDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EmployeeLeaveObject {
        try await self.contract.employees.leave.create(
            employeeId: self.employeeId,
            XeroPayrollNZContracts.API.Employees.Leave.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroPayrollNZContracts.API.Employees.Leave.Request.Create(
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
}
