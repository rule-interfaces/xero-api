public import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct Receipts: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path {
    public var receipts: Xero.Accounting.Path.Receipts { .init(contract: contract) }
}

extension Xero.Accounting.Path.Receipts {
    public func list(
        _ query: XeroAccountingContracts2.Receipts.Request.ListQuery,
        _ headers: XeroAccountingContracts2.Receipts.Request.ListHeaders
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Receipts {
        try await self.contract.receipts.list(query, headers)
    }

    public func create(
        _ query: XeroAccountingContracts2.Receipts.Request.CreateQuery,
        _ headers: XeroAccountingContracts2.Receipts.Request.CreateHeaders,
        _ request: XeroAccountingContracts2.Receipts.Request.Create
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Receipts {
        try await self.contract.receipts.create(query, headers, request)
    }
}
