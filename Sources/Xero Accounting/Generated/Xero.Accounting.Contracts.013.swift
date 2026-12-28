public import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct ExpenseClaims: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path {
    public var expenseClaims: Xero.Accounting.Path.ExpenseClaims { .init(contract: contract) }
}

extension Xero.Accounting.Path.ExpenseClaims {
    public func list(
        _ query: XeroAccountingContracts1.ExpenseClaims.Request.ListQuery,
        _ headers: XeroAccountingContracts1.ExpenseClaims.Request.ListHeaders
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.ExpenseClaims {
        try await self.contract.expenseClaims.list(query, headers)
    }

    public func create(
        _ headers: XeroAccountingContracts1.ExpenseClaims.Request.CreateHeaders,
        _ request: XeroAccountingContracts1.ExpenseClaims.Request.Create
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.ExpenseClaims {
        try await self.contract.expenseClaims.create(headers, request)
    }
}
