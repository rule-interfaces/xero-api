public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Xero_Payroll_NZ_Types

extension Xero.Payroll.NZ.Path.Employee {
    public struct LeavePeriods: Sendable {
        package let contract: XeroPayrollNZContracts.API
        package let employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.NZ.Path.Employee {
    public var leavePeriods: Xero.Payroll.NZ.Path.Employee.LeavePeriods { .init(contract: contract, employeeId: employeeId) }
}

extension Xero.Payroll.NZ.Path.Employee.LeavePeriods {
    public func list(
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
    ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.LeavePeriods {
        try await self.contract.employees.leavePeriods.list(employeeId: self.employeeId, XeroPayrollNZContracts.API.Employees.LeavePeriods.Request.ListQuery(startDate: startDate, endDate: endDate))
    }
}
