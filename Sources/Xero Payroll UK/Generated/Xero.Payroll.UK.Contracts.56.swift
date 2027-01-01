public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Xero_Payroll_UK_Types

extension Xero.Payroll.UK.Path.Employee {
    public struct LeaveTypes: Sendable {
        package let contract: XeroPayrollUKContracts.API
        package let employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.UK.Path.Employee {
    public var leaveTypes: Xero.Payroll.UK.Path.Employee.LeaveTypes { .init(contract: contract, employeeId: employeeId) }
}

extension Xero.Payroll.UK.Path.Employee.LeaveTypes {
    public func list() async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EmployeeLeaveTypes { try await self.contract.employees.leaveTypes.list(employeeId: self.employeeId) }

    public func create(
        leaveTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        scheduleOfAccrual: XeroPayrollUKContracts.API.Employees.LeaveTypes.Request.Create.ScheduleOfAccrual,
        hoursAccruedAnnually: Double? = nil,
        maximumToAccrue: Double? = nil,
        openingBalance: Double? = nil,
        rateAccruedHourly: Double? = nil,
        scheduleOfAccrualDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EmployeeLeaveTypeObject {
        try await self.contract.employees.leaveTypes.create(
            employeeId: self.employeeId,
            XeroPayrollUKContracts.API.Employees.LeaveTypes.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroPayrollUKContracts.API.Employees.LeaveTypes.Request.Create(
                leaveTypeId: leaveTypeId,
                scheduleOfAccrual: scheduleOfAccrual,
                hoursAccruedAnnually: hoursAccruedAnnually,
                maximumToAccrue: maximumToAccrue,
                openingBalance: openingBalance,
                rateAccruedHourly: rateAccruedHourly,
                scheduleOfAccrualDate: scheduleOfAccrualDate
            )
        )
    }
}
