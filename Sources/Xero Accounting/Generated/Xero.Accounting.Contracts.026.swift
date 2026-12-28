public import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct Prepayments: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path {
    public var prepayments: Xero.Accounting.Path.Prepayments { .init(contract: contract) }
}

extension Xero.Accounting.Path.Prepayments {
    public func list(
        _ query: XeroAccountingContracts2.Prepayments.Request.ListQuery,
        _ headers: XeroAccountingContracts2.Prepayments.Request.ListHeaders
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Prepayments {
        try await self.contract.prepayments.list(query, headers)
    }
}
