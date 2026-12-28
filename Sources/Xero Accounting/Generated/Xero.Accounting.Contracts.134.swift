public import Byte
public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path.RepeatingInvoice {
    public struct Attachment: Sendable {
        package let contract: XeroAccountingContracts.API
        package let repeatingInvoiceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let attachmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path.RepeatingInvoice {
    public func attachment(_ attachmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Accounting.Path.RepeatingInvoice.Attachment {
        .init(contract: contract, repeatingInvoiceId: repeatingInvoiceId, attachmentId: attachmentId)
    }
}

extension Xero.Accounting.Path.RepeatingInvoice.Attachment {
    public func get(contentType: String) async throws(Xero.Accounting.Failure) -> [Byte] {
        try await self.contract.repeatingInvoices.attachments.get(
            repeatingInvoiceId: self.repeatingInvoiceId,
            attachmentId: self.attachmentId,
            XeroAccountingContracts2.RepeatingInvoices.Attachments.Request.GetRepeatingInvoiceIdAttachmentIdHeaders(contentType: contentType)
        )
    }
}
