public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_NZ_Types

extension Xero.Payroll.NZ.Path.Employee {
    public struct PaymentMethods: Sendable {
        package let contract: XeroPayrollNZContracts.API
        package let employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.NZ.Path.Employee {
    public var paymentMethods: Xero.Payroll.NZ.Path.Employee.PaymentMethods { .init(contract: contract, employeeId: employeeId) }
}

extension Xero.Payroll.NZ.Path.Employee.PaymentMethods {
    public func get() async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.PaymentMethodObject { try await self.contract.employees.paymentMethods.get(employeeId: self.employeeId) }

    public func create(
        paymentMethod: XeroPayrollNZContracts.API.Employees.PaymentMethods.Request.Create.PaymentMethod? = nil,
        bankAccounts: [Xero.Payroll.NZ.BankAccount]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.PaymentMethodObject {
        try await self.contract.employees.paymentMethods.create(
            employeeId: self.employeeId,
            XeroPayrollNZContracts.API.Employees.PaymentMethods.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroPayrollNZContracts.API.Employees.PaymentMethods.Request.Create(paymentMethod: paymentMethod, bankAccounts: bankAccounts)
        )
    }
}
