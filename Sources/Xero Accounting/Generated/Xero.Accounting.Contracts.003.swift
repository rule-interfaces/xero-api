public import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct Accounts: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path {
    public var accounts: Xero.Accounting.Path.Accounts { .init(contract: contract) }
}

extension Xero.Accounting.Path.Accounts {
    public func list(
        _ query: XeroAccountingContracts1.Accounts.Request.ListQuery,
        _ headers: XeroAccountingContracts1.Accounts.Request.ListHeaders
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Accounts {
        try await self.contract.accounts.list(query, headers)
    }

    public func create(
        _ headers: XeroAccountingContracts1.Accounts.Request.CreateHeaders,
        _ request: XeroAccountingContracts1.Accounts.Request.Create
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Accounts {
        try await self.contract.accounts.create(headers, request)
    }
}
