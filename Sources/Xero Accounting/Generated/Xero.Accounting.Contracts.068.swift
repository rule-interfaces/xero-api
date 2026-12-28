public import Byte
public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path.Contact {
    public struct Attachment: Sendable {
        package let contract: XeroAccountingContracts.API
        package let contactId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let attachmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path.Contact {
    public func attachment(_ attachmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Accounting.Path.Contact.Attachment {
        .init(contract: contract, contactId: contactId, attachmentId: attachmentId)
    }
}

extension Xero.Accounting.Path.Contact.Attachment {
    public func get(contentType: String) async throws(Xero.Accounting.Failure) -> [Byte] {
        try await self.contract.contacts.attachments.get(
            contactId: self.contactId,
            attachmentId: self.attachmentId,
            XeroAccountingContracts1.Contacts.Attachments.Request.GetContactIdAttachmentIdHeaders(contentType: contentType)
        )
    }
}
