public import Coder
public import IETF_RFC_9562
public import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct PurchaseOrder: Sendable {
        package let contract: XeroAccountingContracts.API
        package let purchaseOrderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path {
    public func purchaseOrder(_ purchaseOrderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Accounting.Path.PurchaseOrder { .init(contract: contract, purchaseOrderId: purchaseOrderId) }
}

extension Xero.Accounting.Path.PurchaseOrder {
    public func get() async throws(Xero.Accounting.Failure) -> Xero.Accounting.PurchaseOrders { try await self.contract.purchaseOrders.get(purchaseOrderId: self.purchaseOrderId) }

    public func update(
        _ headers: XeroAccountingContracts2.PurchaseOrders.Request.UpdateHeaders,
        _ request: XeroAccountingContracts2.PurchaseOrders.Request.Update
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.PurchaseOrders {
        try await self.contract.purchaseOrders.update(purchaseOrderId: self.purchaseOrderId, headers, request)
    }
}
