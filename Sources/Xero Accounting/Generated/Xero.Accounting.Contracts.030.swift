import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct RepeatingInvoices: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path {
    public var repeatingInvoices: Xero.Accounting.Path.RepeatingInvoices { .init(contract: contract) }
}

extension Xero.Accounting.Path.RepeatingInvoices {
    public func list(where: String? = nil, order: String? = nil) async throws(Xero.Accounting.Failure) -> Xero.Accounting.RepeatingInvoices {
        try await self.contract.repeatingInvoices.list(XeroAccountingContracts2.RepeatingInvoices.Request.ListQuery(where: `where`, order: order))
    }

    public func updateOrCreate(
        summarizeErrors: Bool? = nil,
        repeatingInvoices: [Xero.Accounting.RepeatingInvoice]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.RepeatingInvoices {
        try await self.contract.repeatingInvoices.updateOrCreate(
            XeroAccountingContracts2.RepeatingInvoices.Request.UpdateOrCreateQuery(summarizeErrors: summarizeErrors),
            XeroAccountingContracts2.RepeatingInvoices.Request.UpdateOrCreateHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts2.RepeatingInvoices.Request.UpdateOrCreate(repeatingInvoices: repeatingInvoices)
        )
    }

    public func create(
        summarizeErrors: Bool? = nil,
        repeatingInvoices: [Xero.Accounting.RepeatingInvoice]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.RepeatingInvoices {
        try await self.contract.repeatingInvoices.create(
            XeroAccountingContracts2.RepeatingInvoices.Request.CreateQuery(summarizeErrors: summarizeErrors),
            XeroAccountingContracts2.RepeatingInvoices.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts2.RepeatingInvoices.Request.Create(repeatingInvoices: repeatingInvoices)
        )
    }
}
