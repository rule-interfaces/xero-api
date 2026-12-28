public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_NZ_Types

extension Xero.Payroll.NZ.Path {
    public struct Employee: Sendable {
        package let contract: XeroPayrollNZContracts.API
        package let employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.NZ.Path {
    public func employee(_ employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Payroll.NZ.Path.Employee { .init(contract: contract, employeeId: employeeId) }
}

extension Xero.Payroll.NZ.Path.Employee {
    public func get() async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EmployeeObject { try await self.contract.employees.get(employeeId: self.employeeId) }

    public func update(
        _ headers: XeroPayrollNZContracts.API.Employees.Request.UpdateHeaders,
        _ request: XeroPayrollNZContracts.API.Employees.Request.Update
    ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EmployeeObject {
        try await self.contract.employees.update(employeeId: self.employeeId, headers, request)
    }

    public func employment(
        _ headers: XeroPayrollNZContracts.API.Employees.Request.EmploymentHeaders,
        _ request: XeroPayrollNZContracts.API.Employees.Request.Employment
    ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EmploymentObject {
        try await self.contract.employees.employment(employeeId: self.employeeId, headers, request)
    }

    public func leaveSetup(
        _ headers: XeroPayrollNZContracts.API.Employees.Request.LeaveSetupHeaders,
        _ request: XeroPayrollNZContracts.API.Employees.Request.LeaveSetup
    ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EmployeeLeaveSetupObject {
        try await self.contract.employees.leaveSetup(employeeId: self.employeeId, headers, request)
    }

    public func payTemplateEarnings(
        _ headers: XeroPayrollNZContracts.API.Employees.Request.PayTemplateEarningsHeaders,
        _ request: [Xero.Payroll.NZ.EarningsTemplate]
    ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EmployeeEarningsTemplates {
        try await self.contract.employees.payTemplateEarnings(employeeId: self.employeeId, headers, request)
    }
}
