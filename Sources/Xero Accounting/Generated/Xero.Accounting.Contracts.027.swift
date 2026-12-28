public import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct PurchaseOrders: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path {
    public var purchaseOrders: Xero.Accounting.Path.PurchaseOrders { .init(contract: contract) }
}

extension Xero.Accounting.Path.PurchaseOrders {
    public func list(
        _ query: XeroAccountingContracts2.PurchaseOrders.Request.ListQuery,
        _ headers: XeroAccountingContracts2.PurchaseOrders.Request.ListHeaders
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.PurchaseOrders {
        try await self.contract.purchaseOrders.list(query, headers)
    }

    public func updateOrCreate(
        _ query: XeroAccountingContracts2.PurchaseOrders.Request.UpdateOrCreateQuery,
        _ headers: XeroAccountingContracts2.PurchaseOrders.Request.UpdateOrCreateHeaders,
        _ request: XeroAccountingContracts2.PurchaseOrders.Request.UpdateOrCreate
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.PurchaseOrders {
        try await self.contract.purchaseOrders.updateOrCreate(query, headers, request)
    }

    public func create(
        _ query: XeroAccountingContracts2.PurchaseOrders.Request.CreateQuery,
        _ headers: XeroAccountingContracts2.PurchaseOrders.Request.CreateHeaders,
        _ request: XeroAccountingContracts2.PurchaseOrders.Request.Create
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.PurchaseOrders {
        try await self.contract.purchaseOrders.create(query, headers, request)
    }
}
