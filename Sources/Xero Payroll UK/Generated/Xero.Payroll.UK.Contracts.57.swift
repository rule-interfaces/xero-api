public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_UK_Types

extension Xero.Payroll.UK.Path.Employee {
    public struct PaymentMethods: Sendable {
        package let contract: XeroPayrollUKContracts.API
        package let employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.UK.Path.Employee {
    public var paymentMethods: Xero.Payroll.UK.Path.Employee.PaymentMethods { .init(contract: contract, employeeId: employeeId) }
}

extension Xero.Payroll.UK.Path.Employee.PaymentMethods {
    public func get() async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.PaymentMethodObject { try await self.contract.employees.paymentMethods.get(employeeId: self.employeeId) }

    public func create(
        _ headers: XeroPayrollUKContracts.API.Employees.PaymentMethods.Request.CreateHeaders,
        _ request: XeroPayrollUKContracts.API.Employees.PaymentMethods.Request.Create
    ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.PaymentMethodObject {
        try await self.contract.employees.paymentMethods.create(employeeId: self.employeeId, headers, request)
    }
}
