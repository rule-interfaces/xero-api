import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct PurchaseOrderNumber: Sendable {
        package let contract: XeroAccountingContracts.API
        package let purchaseOrderNumber: String
    }
}

extension Xero.Accounting.Path {
    public func purchaseOrderNumber(_ purchaseOrderNumber: String) -> Xero.Accounting.Path.PurchaseOrderNumber { .init(contract: contract, purchaseOrderNumber: purchaseOrderNumber) }
}

extension Xero.Accounting.Path.PurchaseOrderNumber {
    public func get() async throws(Xero.Accounting.Failure) -> Xero.Accounting.PurchaseOrders { try await self.contract.purchaseOrders.get(purchaseOrderNumber: self.purchaseOrderNumber) }
}
