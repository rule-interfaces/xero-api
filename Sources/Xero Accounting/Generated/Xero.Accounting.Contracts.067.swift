public import Coder
public import IETF_RFC_9562
public import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path.Contact {
    public struct History: Sendable {
        package let contract: XeroAccountingContracts.API
        package let contactId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path.Contact {
    public var history: Xero.Accounting.Path.Contact.History { .init(contract: contract, contactId: contactId) }
}

extension Xero.Accounting.Path.Contact.History {
    public func list() async throws(Xero.Accounting.Failure) -> Xero.Accounting.HistoryRecords { try await self.contract.contacts.history.list(contactId: self.contactId) }

    public func create(
        _ headers: XeroAccountingContracts1.Contacts.History.Request.CreateHeaders,
        _ request: XeroAccountingContracts1.Contacts.History.Request.Create
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.HistoryRecords {
        try await self.contract.contacts.history.create(contactId: self.contactId, headers, request)
    }
}
