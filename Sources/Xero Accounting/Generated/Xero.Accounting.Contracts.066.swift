public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path.Contact {
    public struct CISSettings: Sendable {
        package let contract: XeroAccountingContracts.API
        package let contactId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path.Contact {
    public var cisSettings: Xero.Accounting.Path.Contact.CISSettings { .init(contract: contract, contactId: contactId) }
}

extension Xero.Accounting.Path.Contact.CISSettings {
    public func get() async throws(Xero.Accounting.Failure) -> Xero.Accounting.CISSettings { try await self.contract.contacts.cisSettings.get(contactId: self.contactId) }
}
