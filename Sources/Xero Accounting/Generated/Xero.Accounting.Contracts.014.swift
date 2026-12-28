public import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct Invoices: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path {
    public var invoices: Xero.Accounting.Path.Invoices { .init(contract: contract) }
}

extension Xero.Accounting.Path.Invoices {
    public func list(
        _ query: XeroAccountingContracts1.Invoices.Request.ListQuery,
        _ headers: XeroAccountingContracts1.Invoices.Request.ListHeaders
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Invoices {
        try await self.contract.invoices.list(query, headers)
    }

    public func updateOrCreate(
        _ query: XeroAccountingContracts1.Invoices.Request.UpdateOrCreateQuery,
        _ headers: XeroAccountingContracts1.Invoices.Request.UpdateOrCreateHeaders,
        _ request: XeroAccountingContracts1.Invoices.Request.UpdateOrCreate
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Invoices {
        try await self.contract.invoices.updateOrCreate(query, headers, request)
    }

    public func create(
        _ query: XeroAccountingContracts1.Invoices.Request.CreateQuery,
        _ headers: XeroAccountingContracts1.Invoices.Request.CreateHeaders,
        _ request: XeroAccountingContracts1.Invoices.Request.Create
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Invoices {
        try await self.contract.invoices.create(query, headers, request)
    }
}
