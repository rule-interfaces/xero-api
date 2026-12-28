public import Coder
public import IETF_RFC_9562
public import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path.PurchaseOrder {
    public struct History: Sendable {
        package let contract: XeroAccountingContracts.API
        package let purchaseOrderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path.PurchaseOrder {
    public var history: Xero.Accounting.Path.PurchaseOrder.History { .init(contract: contract, purchaseOrderId: purchaseOrderId) }
}

extension Xero.Accounting.Path.PurchaseOrder.History {
    public func list() async throws(Xero.Accounting.Failure) -> Xero.Accounting.HistoryRecords { try await self.contract.purchaseOrders.history.list(purchaseOrderId: self.purchaseOrderId) }

    public func create(
        _ headers: XeroAccountingContracts2.PurchaseOrders.History.Request.CreateHeaders,
        _ request: XeroAccountingContracts2.PurchaseOrders.History.Request.Create
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.HistoryRecords {
        try await self.contract.purchaseOrders.history.create(purchaseOrderId: self.purchaseOrderId, headers, request)
    }
}
