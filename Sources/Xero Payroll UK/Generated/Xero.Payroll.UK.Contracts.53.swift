public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_UK_Types

extension Xero.Payroll.UK.Path.Employee {
    public struct LeaveBalances: Sendable {
        package let contract: XeroPayrollUKContracts.API
        package let employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.UK.Path.Employee {
    public var leaveBalances: Xero.Payroll.UK.Path.Employee.LeaveBalances { .init(contract: contract, employeeId: employeeId) }
}

extension Xero.Payroll.UK.Path.Employee.LeaveBalances {
    public func list() async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EmployeeLeaveBalances { try await self.contract.employees.leaveBalances.list(employeeId: self.employeeId) }
}
