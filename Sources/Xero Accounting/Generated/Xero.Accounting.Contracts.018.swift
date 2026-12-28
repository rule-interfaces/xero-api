public import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct Journals: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path {
    public var journals: Xero.Accounting.Path.Journals { .init(contract: contract) }
}

extension Xero.Accounting.Path.Journals {
    public func list(
        _ query: XeroAccountingContracts2.Journals.Request.ListQuery,
        _ headers: XeroAccountingContracts2.Journals.Request.ListHeaders
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Journals {
        try await self.contract.journals.list(query, headers)
    }
}
