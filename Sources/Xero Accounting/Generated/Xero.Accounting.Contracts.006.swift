public import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct BankTransfers: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path {
    public var bankTransfers: Xero.Accounting.Path.BankTransfers { .init(contract: contract) }
}

extension Xero.Accounting.Path.BankTransfers {
    public func list(
        _ query: XeroAccountingContracts1.BankTransfers.Request.ListQuery,
        _ headers: XeroAccountingContracts1.BankTransfers.Request.ListHeaders
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.BankTransfers {
        try await self.contract.bankTransfers.list(query, headers)
    }

    public func delete(
        _ query: XeroAccountingContracts1.BankTransfers.Request.DeleteQuery2,
        _ headers: XeroAccountingContracts1.BankTransfers.Request.DeleteQueryHeaders,
        _ request: XeroAccountingContracts1.BankTransfers.Request.DeleteQuery
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.BankTransfers {
        try await self.contract.bankTransfers.delete(query, headers, request)
    }

    public func create(
        _ headers: XeroAccountingContracts1.BankTransfers.Request.CreateHeaders,
        _ request: XeroAccountingContracts1.BankTransfers.Request.Create
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.BankTransfers {
        try await self.contract.bankTransfers.create(headers, request)
    }
}
