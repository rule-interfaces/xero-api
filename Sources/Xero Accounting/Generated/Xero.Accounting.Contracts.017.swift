public import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct Items: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path {
    public var items: Xero.Accounting.Path.Items { .init(contract: contract) }
}

extension Xero.Accounting.Path.Items {
    public func list(
        _ query: XeroAccountingContracts1.Items.Request.ListQuery,
        _ headers: XeroAccountingContracts1.Items.Request.ListHeaders
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Items {
        try await self.contract.items.list(query, headers)
    }

    public func updateOrCreate(
        _ query: XeroAccountingContracts1.Items.Request.UpdateOrCreateQuery,
        _ headers: XeroAccountingContracts1.Items.Request.UpdateOrCreateHeaders,
        _ request: XeroAccountingContracts1.Items.Request.UpdateOrCreate
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Items {
        try await self.contract.items.updateOrCreate(query, headers, request)
    }

    public func create(
        _ query: XeroAccountingContracts1.Items.Request.CreateQuery,
        _ headers: XeroAccountingContracts1.Items.Request.CreateHeaders,
        _ request: XeroAccountingContracts1.Items.Request.Create
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Items {
        try await self.contract.items.create(query, headers, request)
    }
}
