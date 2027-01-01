import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct TaxRates: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path {
    public var taxRates: Xero.Accounting.Path.TaxRates { .init(contract: contract) }
}

extension Xero.Accounting.Path.TaxRates {
    public func list(where: String? = nil, order: String? = nil) async throws(Xero.Accounting.Failure) -> Xero.Accounting.TaxRates {
        try await self.contract.taxRates.list(XeroAccountingContracts2.TaxRates.Request.ListQuery(where: `where`, order: order))
    }

    public func update(taxRates: [Xero.Accounting.TaxRate]? = nil, idempotencyKey: String? = nil) async throws(Xero.Accounting.Failure) -> Xero.Accounting.TaxRates {
        try await self.contract.taxRates.update(
            XeroAccountingContracts2.TaxRates.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts2.TaxRates.Request.Update(taxRates: taxRates)
        )
    }

    public func create(taxRates: [Xero.Accounting.TaxRate]? = nil, idempotencyKey: String? = nil) async throws(Xero.Accounting.Failure) -> Xero.Accounting.TaxRates {
        try await self.contract.taxRates.create(
            XeroAccountingContracts2.TaxRates.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts2.TaxRates.Request.Create(taxRates: taxRates)
        )
    }
}
