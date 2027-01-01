public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct Contact: Sendable {
        package let contract: XeroAccountingContracts.API
        package let contactId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path {
    public func contact(_ contactId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Accounting.Path.Contact { .init(contract: contract, contactId: contactId) }
}

extension Xero.Accounting.Path.Contact {
    public func get() async throws(Xero.Accounting.Failure) -> Xero.Accounting.Contacts { try await self.contract.contacts.get(contactId: self.contactId) }

    public func update(
        pagination: Xero.Accounting.Pagination? = nil,
        warnings: [Xero.Accounting.ValidationError]? = nil,
        contacts: [Xero.Accounting.Contact]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Contacts {
        try await self.contract.contacts.update(
            contactId: self.contactId,
            XeroAccountingContracts1.Contacts.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts1.Contacts.Request.Update(pagination: pagination, warnings: warnings, contacts: contacts)
        )
    }
}
