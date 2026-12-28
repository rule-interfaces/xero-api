public import Byte
public import Coder
public import IETF_RFC_9562
public import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path.PurchaseOrder {
    public struct FileName: Sendable {
        package let contract: XeroAccountingContracts.API
        package let purchaseOrderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let fileName: String
    }
}

extension Xero.Accounting.Path.PurchaseOrder {
    public func fileName(_ fileName: String) -> Xero.Accounting.Path.PurchaseOrder.FileName { .init(contract: contract, purchaseOrderId: purchaseOrderId, fileName: fileName) }
}

extension Xero.Accounting.Path.PurchaseOrder.FileName {
    public func get(contentType: String) async throws(Xero.Accounting.Failure) -> [Byte] {
        try await self.contract.purchaseOrders.attachments.get(
            purchaseOrderId: self.purchaseOrderId,
            fileName: self.fileName,
            XeroAccountingContracts2.PurchaseOrders.Attachments.Request.GetPurchaseOrderIdFileNameHeaders(contentType: contentType)
        )
    }

    public func update(_ headers: XeroAccountingContracts2.PurchaseOrders.Attachments.Request.UpdateHeaders, _ request: [Byte]) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Attachments {
        try await self.contract.purchaseOrders.attachments.update(purchaseOrderId: self.purchaseOrderId, fileName: self.fileName, headers, request)
    }

    public func create(_ headers: XeroAccountingContracts2.PurchaseOrders.Attachments.Request.CreateHeaders, _ request: [Byte]) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Attachments {
        try await self.contract.purchaseOrders.attachments.create(purchaseOrderId: self.purchaseOrderId, fileName: self.fileName, headers, request)
    }
}
