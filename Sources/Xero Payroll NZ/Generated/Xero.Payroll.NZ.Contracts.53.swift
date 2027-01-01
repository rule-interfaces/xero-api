public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Xero_Payroll_NZ_Types

extension Xero.Payroll.NZ.Path.Employee {
    public struct WorkingPatterns: Sendable {
        package let contract: XeroPayrollNZContracts.API
        package let employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.NZ.Path.Employee {
    public var workingPatterns: Xero.Payroll.NZ.Path.Employee.WorkingPatterns { .init(contract: contract, employeeId: employeeId) }
}

extension Xero.Payroll.NZ.Path.Employee.WorkingPatterns {
    public func list() async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EmployeeWorkingPatternsObject { try await self.contract.employees.workingPatterns.list(employeeId: self.employeeId) }

    public func create(
        effectiveFrom: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        workingWeeks: [Xero.Payroll.NZ.WorkingWeek],
        idempotencyKey: String? = nil
    ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EmployeeWorkingPatternWithWorkingWeeksObject {
        try await self.contract.employees.workingPatterns.create(
            employeeId: self.employeeId,
            XeroPayrollNZContracts.API.Employees.WorkingPatterns.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroPayrollNZContracts.API.Employees.WorkingPatterns.Request.Create(effectiveFrom: effectiveFrom, workingWeeks: workingWeeks)
        )
    }
}
