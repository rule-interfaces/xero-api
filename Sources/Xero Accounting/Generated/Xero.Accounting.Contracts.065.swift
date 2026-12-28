public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path.Contact {
    public struct Attachments: Sendable {
        package let contract: XeroAccountingContracts.API
        package let contactId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path.Contact {
    public var attachments: Xero.Accounting.Path.Contact.Attachments { .init(contract: contract, contactId: contactId) }
}

extension Xero.Accounting.Path.Contact.Attachments {
    public func list() async throws(Xero.Accounting.Failure) -> Xero.Accounting.Attachments { try await self.contract.contacts.attachments.list(contactId: self.contactId) }
}
