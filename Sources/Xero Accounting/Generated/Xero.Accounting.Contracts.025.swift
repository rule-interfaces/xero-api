import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct PaymentServices: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path {
    public var paymentServices: Xero.Accounting.Path.PaymentServices { .init(contract: contract) }
}

extension Xero.Accounting.Path.PaymentServices {
    public func list() async throws(Xero.Accounting.Failure) -> Xero.Accounting.PaymentServices { try await self.contract.paymentServices.list() }

    public func create(paymentServices: [Xero.Accounting.PaymentService]? = nil, idempotencyKey: String? = nil) async throws(Xero.Accounting.Failure) -> Xero.Accounting.PaymentServices {
        try await self.contract.paymentServices.create(
            XeroAccountingContracts2.PaymentServices.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts2.PaymentServices.Request.Create(paymentServices: paymentServices)
        )
    }
}
