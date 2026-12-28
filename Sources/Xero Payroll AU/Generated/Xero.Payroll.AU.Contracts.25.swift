public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_AU_Types

extension Xero.Payroll.AU.Path {
    public struct Employee: Sendable {
        package let contract: XeroPayrollAUContracts.API
        package let employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.AU.Path {
    public func employee(_ employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Payroll.AU.Path.Employee { .init(contract: contract, employeeId: employeeId) }
}

extension Xero.Payroll.AU.Path.Employee {
    public func get() async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.Employees { try await self.contract.employees.get(employeeId: self.employeeId) }

    public func update(
        _ headers: XeroPayrollAUContracts.API.Employees.Request.UpdateHeaders,
        _ request: [Xero.Payroll.AU.Employee]
    ) async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.Employees {
        try await self.contract.employees.update(employeeId: self.employeeId, headers, request)
    }
}
