public import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct Overpayments: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path {
    public var overpayments: Xero.Accounting.Path.Overpayments { .init(contract: contract) }
}

extension Xero.Accounting.Path.Overpayments {
    public func list(
        _ query: XeroAccountingContracts2.Overpayments.Request.ListQuery,
        _ headers: XeroAccountingContracts2.Overpayments.Request.ListHeaders
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Overpayments {
        try await self.contract.overpayments.list(query, headers)
    }
}
