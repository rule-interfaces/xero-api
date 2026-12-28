public import Byte
public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path.PurchaseOrder {
    public struct Attachment: Sendable {
        package let contract: XeroAccountingContracts.API
        package let purchaseOrderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let attachmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path.PurchaseOrder {
    public func attachment(_ attachmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Accounting.Path.PurchaseOrder.Attachment {
        .init(contract: contract, purchaseOrderId: purchaseOrderId, attachmentId: attachmentId)
    }
}

extension Xero.Accounting.Path.PurchaseOrder.Attachment {
    public func get(contentType: String) async throws(Xero.Accounting.Failure) -> [Byte] {
        try await self.contract.purchaseOrders.attachments.get(
            purchaseOrderId: self.purchaseOrderId,
            attachmentId: self.attachmentId,
            XeroAccountingContracts2.PurchaseOrders.Attachments.Request.GetPurchaseOrderIdAttachmentIdHeaders(contentType: contentType)
        )
    }
}
