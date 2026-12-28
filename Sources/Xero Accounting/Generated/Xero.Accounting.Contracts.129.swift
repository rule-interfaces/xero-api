public import Byte
public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path.Receipt {
    public struct Attachment: Sendable {
        package let contract: XeroAccountingContracts.API
        package let receiptId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let attachmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path.Receipt {
    public func attachment(_ attachmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Accounting.Path.Receipt.Attachment {
        .init(contract: contract, receiptId: receiptId, attachmentId: attachmentId)
    }
}

extension Xero.Accounting.Path.Receipt.Attachment {
    public func get(contentType: String) async throws(Xero.Accounting.Failure) -> [Byte] {
        try await self.contract.receipts.attachments.get(
            receiptId: self.receiptId,
            attachmentId: self.attachmentId,
            XeroAccountingContracts2.Receipts.Attachments.Request.GetReceiptIdAttachmentIdHeaders(contentType: contentType)
        )
    }
}
