public import Byte
public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path.ManualJournal {
    public struct Attachment: Sendable {
        package let contract: XeroAccountingContracts.API
        package let manualJournalId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let attachmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path.ManualJournal {
    public func attachment(_ attachmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Accounting.Path.ManualJournal.Attachment {
        .init(contract: contract, manualJournalId: manualJournalId, attachmentId: attachmentId)
    }
}

extension Xero.Accounting.Path.ManualJournal.Attachment {
    public func get(contentType: String) async throws(Xero.Accounting.Failure) -> [Byte] {
        try await self.contract.manualJournals.attachments.get(
            manualJournalId: self.manualJournalId,
            attachmentId: self.attachmentId,
            XeroAccountingContracts2.ManualJournals.Attachments.Request.GetManualJournalIdAttachmentIdHeaders(contentType: contentType)
        )
    }
}
