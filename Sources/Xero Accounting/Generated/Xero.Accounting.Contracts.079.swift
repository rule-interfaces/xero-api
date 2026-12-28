public import Byte
public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path.CreditNote {
    public struct Attachment: Sendable {
        package let contract: XeroAccountingContracts.API
        package let creditNoteId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let attachmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path.CreditNote {
    public func attachment(_ attachmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Accounting.Path.CreditNote.Attachment {
        .init(contract: contract, creditNoteId: creditNoteId, attachmentId: attachmentId)
    }
}

extension Xero.Accounting.Path.CreditNote.Attachment {
    public func get(contentType: String) async throws(Xero.Accounting.Failure) -> [Byte] {
        try await self.contract.creditNotes.attachments.get(
            creditNoteId: self.creditNoteId,
            attachmentId: self.attachmentId,
            XeroAccountingContracts1.CreditNotes.Attachments.Request.GetCreditNoteIdAttachmentIdHeaders(contentType: contentType)
        )
    }
}
