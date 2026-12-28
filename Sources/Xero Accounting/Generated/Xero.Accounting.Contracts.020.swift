public import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct ManualJournals: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path {
    public var manualJournals: Xero.Accounting.Path.ManualJournals { .init(contract: contract) }
}

extension Xero.Accounting.Path.ManualJournals {
    public func list(
        _ query: XeroAccountingContracts2.ManualJournals.Request.ListQuery,
        _ headers: XeroAccountingContracts2.ManualJournals.Request.ListHeaders
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.ManualJournals {
        try await self.contract.manualJournals.list(query, headers)
    }

    public func updateOrCreate(
        _ query: XeroAccountingContracts2.ManualJournals.Request.UpdateOrCreateQuery,
        _ headers: XeroAccountingContracts2.ManualJournals.Request.UpdateOrCreateHeaders,
        _ request: XeroAccountingContracts2.ManualJournals.Request.UpdateOrCreate
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.ManualJournals {
        try await self.contract.manualJournals.updateOrCreate(query, headers, request)
    }

    public func create(
        _ query: XeroAccountingContracts2.ManualJournals.Request.CreateQuery,
        _ headers: XeroAccountingContracts2.ManualJournals.Request.CreateHeaders,
        _ request: XeroAccountingContracts2.ManualJournals.Request.Create
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.ManualJournals {
        try await self.contract.manualJournals.create(query, headers, request)
    }
}
