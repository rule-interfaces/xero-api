public import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct BankTransactions: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path {
    public var bankTransactions: Xero.Accounting.Path.BankTransactions { .init(contract: contract) }
}

extension Xero.Accounting.Path.BankTransactions {
    public func list(
        _ query: XeroAccountingContracts1.BankTransactions.Request.ListQuery,
        _ headers: XeroAccountingContracts1.BankTransactions.Request.ListHeaders
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.BankTransactions {
        try await self.contract.bankTransactions.list(query, headers)
    }

    public func updateOrCreate(
        _ query: XeroAccountingContracts1.BankTransactions.Request.UpdateOrCreateQuery,
        _ headers: XeroAccountingContracts1.BankTransactions.Request.UpdateOrCreateHeaders,
        _ request: XeroAccountingContracts1.BankTransactions.Request.UpdateOrCreate
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.BankTransactions {
        try await self.contract.bankTransactions.updateOrCreate(query, headers, request)
    }

    public func create(
        _ query: XeroAccountingContracts1.BankTransactions.Request.CreateQuery,
        _ headers: XeroAccountingContracts1.BankTransactions.Request.CreateHeaders,
        _ request: XeroAccountingContracts1.BankTransactions.Request.Create
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.BankTransactions {
        try await self.contract.bankTransactions.create(query, headers, request)
    }
}
