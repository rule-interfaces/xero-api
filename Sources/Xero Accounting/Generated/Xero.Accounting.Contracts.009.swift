public import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct Contacts: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path {
    public var contacts: Xero.Accounting.Path.Contacts { .init(contract: contract) }
}

extension Xero.Accounting.Path.Contacts {
    public func list(
        _ query: XeroAccountingContracts1.Contacts.Request.ListQuery,
        _ headers: XeroAccountingContracts1.Contacts.Request.ListHeaders
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Contacts {
        try await self.contract.contacts.list(query, headers)
    }

    public func updateOrCreate(
        _ query: XeroAccountingContracts1.Contacts.Request.UpdateOrCreateQuery,
        _ headers: XeroAccountingContracts1.Contacts.Request.UpdateOrCreateHeaders,
        _ request: XeroAccountingContracts1.Contacts.Request.UpdateOrCreate
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Contacts {
        try await self.contract.contacts.updateOrCreate(query, headers, request)
    }

    public func create(
        _ query: XeroAccountingContracts1.Contacts.Request.CreateQuery,
        _ headers: XeroAccountingContracts1.Contacts.Request.CreateHeaders,
        _ request: XeroAccountingContracts1.Contacts.Request.Create
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Contacts {
        try await self.contract.contacts.create(query, headers, request)
    }
}
