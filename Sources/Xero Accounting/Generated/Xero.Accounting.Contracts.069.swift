public import Byte
public import Coder
public import IETF_RFC_9562
public import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path.Contact {
    public struct FileName: Sendable {
        package let contract: XeroAccountingContracts.API
        package let contactId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let fileName: String
    }
}

extension Xero.Accounting.Path.Contact {
    public func fileName(_ fileName: String) -> Xero.Accounting.Path.Contact.FileName { .init(contract: contract, contactId: contactId, fileName: fileName) }
}

extension Xero.Accounting.Path.Contact.FileName {
    public func get(contentType: String) async throws(Xero.Accounting.Failure) -> [Byte] {
        try await self.contract.contacts.attachments.get(
            contactId: self.contactId,
            fileName: self.fileName,
            XeroAccountingContracts1.Contacts.Attachments.Request.GetContactIdFileNameHeaders(contentType: contentType)
        )
    }

    public func update(_ headers: XeroAccountingContracts1.Contacts.Attachments.Request.UpdateHeaders, _ request: [Byte]) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Attachments {
        try await self.contract.contacts.attachments.update(contactId: self.contactId, fileName: self.fileName, headers, request)
    }

    public func create(_ headers: XeroAccountingContracts1.Contacts.Attachments.Request.CreateHeaders, _ request: [Byte]) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Attachments {
        try await self.contract.contacts.attachments.create(contactId: self.contactId, fileName: self.fileName, headers, request)
    }
}
