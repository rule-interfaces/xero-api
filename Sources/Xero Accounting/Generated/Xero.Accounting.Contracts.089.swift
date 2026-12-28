public import Byte
public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path.Invoice {
    public struct Attachment: Sendable {
        package let contract: XeroAccountingContracts.API
        package let invoiceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let attachmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path.Invoice {
    public func attachment(_ attachmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Accounting.Path.Invoice.Attachment {
        .init(contract: contract, invoiceId: invoiceId, attachmentId: attachmentId)
    }
}

extension Xero.Accounting.Path.Invoice.Attachment {
    public func get(contentType: String) async throws(Xero.Accounting.Failure) -> [Byte] {
        try await self.contract.invoices.attachments.get(
            invoiceId: self.invoiceId,
            attachmentId: self.attachmentId,
            XeroAccountingContracts1.Invoices.Attachments.Request.GetInvoiceIdAttachmentIdHeaders(contentType: contentType)
        )
    }
}
