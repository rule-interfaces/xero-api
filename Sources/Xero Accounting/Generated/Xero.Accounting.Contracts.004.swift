public import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct BatchPayments: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path {
    public var batchPayments: Xero.Accounting.Path.BatchPayments { .init(contract: contract) }
}

extension Xero.Accounting.Path.BatchPayments {
    public func list(
        _ query: XeroAccountingContracts1.BatchPayments.Request.ListQuery,
        _ headers: XeroAccountingContracts1.BatchPayments.Request.ListHeaders
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.BatchPayments {
        try await self.contract.batchPayments.list(query, headers)
    }

    public func delete(
        _ headers: XeroAccountingContracts1.BatchPayments.Request.DeleteHeaders2,
        _ request: XeroAccountingContracts1.BatchPayments.Request.DeleteHeaders
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.BatchPayments {
        try await self.contract.batchPayments.delete(headers, request)
    }

    public func create(
        _ query: XeroAccountingContracts1.BatchPayments.Request.CreateQuery,
        _ headers: XeroAccountingContracts1.BatchPayments.Request.CreateHeaders,
        _ request: XeroAccountingContracts1.BatchPayments.Request.Create
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.BatchPayments {
        try await self.contract.batchPayments.create(query, headers, request)
    }
}
