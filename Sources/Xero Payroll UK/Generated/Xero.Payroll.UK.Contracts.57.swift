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
        paymentMethod: XeroPayrollUKContracts.API.Employees.PaymentMethods.Request.Create.PaymentMethod,
        bankAccounts: [Xero.Payroll.UK.BankAccount]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.PaymentMethodObject {
        try await self.contract.employees.paymentMethods.create(
            employeeId: self.employeeId,
            XeroPayrollUKContracts.API.Employees.PaymentMethods.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroPayrollUKContracts.API.Employees.PaymentMethods.Request.Create(paymentMethod: paymentMethod, bankAccounts: bankAccounts)
        )
    }
}
