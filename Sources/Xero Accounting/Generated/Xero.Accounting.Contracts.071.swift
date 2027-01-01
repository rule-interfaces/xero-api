public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct ContactGroup: Sendable {
        package let contract: XeroAccountingContracts.API
        package let contactGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path {
    public func contactGroup(_ contactGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Accounting.Path.ContactGroup { .init(contract: contract, contactGroupId: contactGroupId) }
}

extension Xero.Accounting.Path.ContactGroup {
    public func get() async throws(Xero.Accounting.Failure) -> Xero.Accounting.ContactGroups { try await self.contract.contactGroups.get(contactGroupId: self.contactGroupId) }

    public func update(contactGroups: [Xero.Accounting.ContactGroup]? = nil, idempotencyKey: String? = nil) async throws(Xero.Accounting.Failure) -> Xero.Accounting.ContactGroups {
        try await self.contract.contactGroups.update(
            contactGroupId: self.contactGroupId,
            XeroAccountingContracts1.ContactGroups.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts1.ContactGroups.Request.Update(contactGroups: contactGroups)
        )
    }
}
