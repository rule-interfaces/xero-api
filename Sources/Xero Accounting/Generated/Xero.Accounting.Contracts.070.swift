import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct ContactNumber: Sendable {
        package let contract: XeroAccountingContracts.API
        package let contactNumber: String
    }
}

extension Xero.Accounting.Path {
    public func contactNumber(_ contactNumber: String) -> Xero.Accounting.Path.ContactNumber { .init(contract: contract, contactNumber: contactNumber) }
}

extension Xero.Accounting.Path.ContactNumber {
    public func get() async throws(Xero.Accounting.Failure) -> Xero.Accounting.Contacts { try await self.contract.contacts.get(contactNumber: self.contactNumber) }
}
