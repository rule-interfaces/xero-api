public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_UK_Types

extension Xero.Payroll.UK.Path.StatutoryLeaves {
    public struct Employee: Sendable {
        package let contract: XeroPayrollUKContracts.API
        package let employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.UK.Path.StatutoryLeaves {
    public func employee(_ employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Payroll.UK.Path.StatutoryLeaves.Employee { .init(contract: contract, employeeId: employeeId) }
}

extension Xero.Payroll.UK.Path.StatutoryLeaves.Employee {
    public func list(activeOnly: Bool? = nil) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EmployeeStatutoryLeavesSummaries {
        try await self.contract.statutoryLeaves.summary.list(employeeId: self.employeeId, XeroPayrollUKContracts.API.StatutoryLeaves.Summary.Request.ListQuery(activeOnly: activeOnly))
    }
}
