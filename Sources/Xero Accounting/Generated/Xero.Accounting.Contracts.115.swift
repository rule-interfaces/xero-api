public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_2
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

    public func create(historyRecords: [Xero.Accounting.HistoryRecord]? = nil, idempotencyKey: String? = nil) async throws(Xero.Accounting.Failure) -> Xero.Accounting.HistoryRecords {
        try await self.contract.purchaseOrders.history.create(
            purchaseOrderId: self.purchaseOrderId,
            XeroAccountingContracts2.PurchaseOrders.History.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts2.PurchaseOrders.History.Request.Create(historyRecords: historyRecords)
        )
    }
}
