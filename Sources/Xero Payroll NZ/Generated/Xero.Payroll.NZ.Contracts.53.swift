public import Coder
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
        _ headers: XeroPayrollNZContracts.API.Employees.WorkingPatterns.Request.CreateHeaders,
        _ request: XeroPayrollNZContracts.API.Employees.WorkingPatterns.Request.Create
    ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EmployeeWorkingPatternWithWorkingWeeksObject {
        try await self.contract.employees.workingPatterns.create(employeeId: self.employeeId, headers, request)
    }
}
