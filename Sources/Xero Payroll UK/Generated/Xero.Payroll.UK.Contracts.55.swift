public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Xero_Payroll_UK_Types

extension Xero.Payroll.UK.Path.Employee {
    public struct LeavePeriods: Sendable {
        package let contract: XeroPayrollUKContracts.API
        package let employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.UK.Path.Employee {
    public var leavePeriods: Xero.Payroll.UK.Path.Employee.LeavePeriods { .init(contract: contract, employeeId: employeeId) }
}

extension Xero.Payroll.UK.Path.Employee.LeavePeriods {
    public func list(
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
    ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.LeavePeriods {
        try await self.contract.employees.leavePeriods.list(employeeId: self.employeeId, XeroPayrollUKContracts.API.Employees.LeavePeriods.Request.ListQuery(startDate: startDate, endDate: endDate))
    }
}
