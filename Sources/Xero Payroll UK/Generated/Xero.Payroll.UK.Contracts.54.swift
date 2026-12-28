public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Xero_Payroll_UK_Types

extension Xero.Payroll.UK.Path.Employee {
    public struct StatutoryLeaveBalance: Sendable {
        package let contract: XeroPayrollUKContracts.API
        package let employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.UK.Path.Employee {
    public var statutoryLeaveBalance: Xero.Payroll.UK.Path.Employee.StatutoryLeaveBalance { .init(contract: contract, employeeId: employeeId) }
}

extension Xero.Payroll.UK.Path.Employee.StatutoryLeaveBalance {
    public func get(
        leaveType: String? = nil,
        asOfDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
    ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EmployeeStatutoryLeaveBalanceObject {
        try await self.contract.employees.statutoryLeaveBalance.get(
            employeeId: self.employeeId,
            XeroPayrollUKContracts.API.Employees.StatutoryLeaveBalance.Request.GetQuery(leaveType: leaveType, asOfDate: asOfDate)
        )
    }
}
