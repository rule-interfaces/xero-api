public import Coder
public import IETF_RFC_3339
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
        leaveTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        scheduleOfAccrual: XeroPayrollNZContracts.API.Employees.LeaveTypes.Request.Create.ScheduleOfAccrual? = nil,
        unitsAccruedAnnually: Double? = nil,
        typeOfUnitsToAccrue: String? = nil,
        maximumToAccrue: Double? = nil,
        openingBalance: Double? = nil,
        openingBalanceTypeOfUnits: String? = nil,
        rateAccruedHourly: Double? = nil,
        percentageOfGrossEarnings: Double? = nil,
        includeHolidayPayEveryPay: Bool? = nil,
        showAnnualLeaveInAdvance: Bool? = nil,
        annualLeaveTotalAmountPaid: Double? = nil,
        scheduleOfAccrualDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EmployeeLeaveTypeObject {
        try await self.contract.employees.leaveTypes.create(
            employeeId: self.employeeId,
            XeroPayrollNZContracts.API.Employees.LeaveTypes.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroPayrollNZContracts.API.Employees.LeaveTypes.Request.Create(
                leaveTypeId: leaveTypeId,
                scheduleOfAccrual: scheduleOfAccrual,
                unitsAccruedAnnually: unitsAccruedAnnually,
                typeOfUnitsToAccrue: typeOfUnitsToAccrue,
                maximumToAccrue: maximumToAccrue,
                openingBalance: openingBalance,
                openingBalanceTypeOfUnits: openingBalanceTypeOfUnits,
                rateAccruedHourly: rateAccruedHourly,
                percentageOfGrossEarnings: percentageOfGrossEarnings,
                includeHolidayPayEveryPay: includeHolidayPayEveryPay,
                showAnnualLeaveInAdvance: showAnnualLeaveInAdvance,
                annualLeaveTotalAmountPaid: annualLeaveTotalAmountPaid,
                scheduleOfAccrualDate: scheduleOfAccrualDate
            )
        )
    }
}
