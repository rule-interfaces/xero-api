public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_NZ_Types

extension Xero.Payroll.NZ.Path.Employee {
    public struct PayTemplates: Sendable {
        package let contract: XeroPayrollNZContracts.API
        package let employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.NZ.Path.Employee {
    public var payTemplates: Xero.Payroll.NZ.Path.Employee.PayTemplates { .init(contract: contract, employeeId: employeeId) }
}

extension Xero.Payroll.NZ.Path.Employee.PayTemplates {
    public func get() async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EmployeePayTemplates { try await self.contract.employees.payTemplates.get(employeeId: self.employeeId) }
}
