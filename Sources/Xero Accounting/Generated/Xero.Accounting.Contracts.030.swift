public import Xero_Accounting_Contracts_2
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
        _ query: XeroAccountingContracts2.RepeatingInvoices.Request.UpdateOrCreateQuery,
        _ headers: XeroAccountingContracts2.RepeatingInvoices.Request.UpdateOrCreateHeaders,
        _ request: XeroAccountingContracts2.RepeatingInvoices.Request.UpdateOrCreate
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.RepeatingInvoices {
        try await self.contract.repeatingInvoices.updateOrCreate(query, headers, request)
    }

    public func create(
        _ query: XeroAccountingContracts2.RepeatingInvoices.Request.CreateQuery,
        _ headers: XeroAccountingContracts2.RepeatingInvoices.Request.CreateHeaders,
        _ request: XeroAccountingContracts2.RepeatingInvoices.Request.Create
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.RepeatingInvoices {
        try await self.contract.repeatingInvoices.create(query, headers, request)
    }
}
