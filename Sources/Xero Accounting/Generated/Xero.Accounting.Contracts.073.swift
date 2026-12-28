public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path.ContactGroup {
    public struct Contact: Sendable {
        package let contract: XeroAccountingContracts.API
        package let contactGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let contactId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path.ContactGroup {
    public func contact(_ contactId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Accounting.Path.ContactGroup.Contact {
        .init(contract: contract, contactGroupId: contactGroupId, contactId: contactId)
    }
}

extension Xero.Accounting.Path.ContactGroup.Contact {
    public func delete() async throws(Xero.Accounting.Failure) { try await self.contract.contactGroups.contacts.delete(contactGroupId: self.contactGroupId, contactId: self.contactId) }
}
