public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_UK_Types

extension Xero.Payroll.UK.Path.Employee {
    public struct PayTemplates: Sendable {
        package let contract: XeroPayrollUKContracts.API
        package let employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.UK.Path.Employee {
    public var payTemplates: Xero.Payroll.UK.Path.Employee.PayTemplates { .init(contract: contract, employeeId: employeeId) }
}

extension Xero.Payroll.UK.Path.Employee.PayTemplates {
    public func get() async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EmployeePayTemplateObject { try await self.contract.employees.payTemplates.get(employeeId: self.employeeId) }
}
