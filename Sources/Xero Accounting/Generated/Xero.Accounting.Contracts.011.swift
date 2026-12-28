public import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct CreditNotes: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path {
    public var creditNotes: Xero.Accounting.Path.CreditNotes { .init(contract: contract) }
}

extension Xero.Accounting.Path.CreditNotes {
    public func list(
        _ query: XeroAccountingContracts1.CreditNotes.Request.ListQuery,
        _ headers: XeroAccountingContracts1.CreditNotes.Request.ListHeaders
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.CreditNotes {
        try await self.contract.creditNotes.list(query, headers)
    }

    public func updateOrCreate(
        _ query: XeroAccountingContracts1.CreditNotes.Request.UpdateOrCreateQuery,
        _ headers: XeroAccountingContracts1.CreditNotes.Request.UpdateOrCreateHeaders,
        _ request: XeroAccountingContracts1.CreditNotes.Request.UpdateOrCreate
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.CreditNotes {
        try await self.contract.creditNotes.updateOrCreate(query, headers, request)
    }

    public func create(
        _ query: XeroAccountingContracts1.CreditNotes.Request.CreateQuery,
        _ headers: XeroAccountingContracts1.CreditNotes.Request.CreateHeaders,
        _ request: XeroAccountingContracts1.CreditNotes.Request.Create
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.CreditNotes {
        try await self.contract.creditNotes.create(query, headers, request)
    }
}
