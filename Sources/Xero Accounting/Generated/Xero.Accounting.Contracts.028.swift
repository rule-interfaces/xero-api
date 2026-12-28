public import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct Quotes: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path {
    public var quotes: Xero.Accounting.Path.Quotes { .init(contract: contract) }
}

extension Xero.Accounting.Path.Quotes {
    public func list(
        _ query: XeroAccountingContracts2.Quotes.Request.ListQuery,
        _ headers: XeroAccountingContracts2.Quotes.Request.ListHeaders
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Quotes {
        try await self.contract.quotes.list(query, headers)
    }

    public func updateOrCreate(
        _ query: XeroAccountingContracts2.Quotes.Request.UpdateOrCreateQuery,
        _ headers: XeroAccountingContracts2.Quotes.Request.UpdateOrCreateHeaders,
        _ request: XeroAccountingContracts2.Quotes.Request.UpdateOrCreate
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Quotes {
        try await self.contract.quotes.updateOrCreate(query, headers, request)
    }

    public func create(
        _ query: XeroAccountingContracts2.Quotes.Request.CreateQuery,
        _ headers: XeroAccountingContracts2.Quotes.Request.CreateHeaders,
        _ request: XeroAccountingContracts2.Quotes.Request.Create
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Quotes {
        try await self.contract.quotes.create(query, headers, request)
    }
}
