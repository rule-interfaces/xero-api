public import Coder
public import IETF_RFC_9562
public import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path.ContactGroup {
    public struct Contacts: Sendable {
        package let contract: XeroAccountingContracts.API
        package let contactGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path.ContactGroup {
    public var contacts: Xero.Accounting.Path.ContactGroup.Contacts { .init(contract: contract, contactGroupId: contactGroupId) }
}

extension Xero.Accounting.Path.ContactGroup.Contacts {
    public func create(
        _ headers: XeroAccountingContracts1.ContactGroups.Contacts.Request.CreateHeaders,
        _ request: XeroAccountingContracts1.ContactGroups.Contacts.Request.Create
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Contacts {
        try await self.contract.contactGroups.contacts.create(contactGroupId: self.contactGroupId, headers, request)
    }

    public func delete() async throws(Xero.Accounting.Failure) { try await self.contract.contactGroups.contacts.delete(contactGroupId: self.contactGroupId) }
}
