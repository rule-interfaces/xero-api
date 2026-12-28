public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_NZ_Types

extension Xero.Payroll.NZ.Path.Employee {
    public struct EmployeeWorkingPattern: Sendable {
        package let contract: XeroPayrollNZContracts.API
        package let employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let employeeWorkingPatternId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.NZ.Path.Employee {
    public func employeeWorkingPattern(_ employeeWorkingPatternId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Payroll.NZ.Path.Employee.EmployeeWorkingPattern {
        .init(contract: contract, employeeId: employeeId, employeeWorkingPatternId: employeeWorkingPatternId)
    }
}

extension Xero.Payroll.NZ.Path.Employee.EmployeeWorkingPattern {
    public func get() async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EmployeeWorkingPatternWithWorkingWeeksObject {
        try await self.contract.employees.workingPatterns.get(employeeId: self.employeeId, employeeWorkingPatternId: self.employeeWorkingPatternId)
    }

    public func delete() async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EmployeeLeaveObject {
        try await self.contract.employees.workingPatterns.delete(employeeId: self.employeeId, employeeWorkingPatternId: self.employeeWorkingPatternId)
    }
}
