public import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct Payments: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path {
    public var payments: Xero.Accounting.Path.Payments { .init(contract: contract) }
}

extension Xero.Accounting.Path.Payments {
    public func list(
        _ query: XeroAccountingContracts2.Payments.Request.ListQuery,
        _ headers: XeroAccountingContracts2.Payments.Request.ListHeaders
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Payments {
        try await self.contract.payments.list(query, headers)
    }

    public func create(
        _ headers: XeroAccountingContracts2.Payments.Request.CreateHeaders2,
        _ request: XeroAccountingContracts2.Payments.Request.CreateHeaders
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Payments {
        try await self.contract.payments.create(headers, request)
    }

    public func create(
        _ query: XeroAccountingContracts2.Payments.Request.CreateQuery2,
        _ headers: XeroAccountingContracts2.Payments.Request.CreateQueryHeaders,
        _ request: XeroAccountingContracts2.Payments.Request.CreateQuery
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Payments {
        try await self.contract.payments.create(query, headers, request)
    }
}
