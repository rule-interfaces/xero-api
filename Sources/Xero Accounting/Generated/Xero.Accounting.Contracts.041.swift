public import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct Setup: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path {
    public var setup: Xero.Accounting.Path.Setup { .init(contract: contract) }
}

extension Xero.Accounting.Path.Setup {
    public func create(
        _ headers: XeroAccountingContracts2.Setup.Request.CreateHeaders,
        _ request: XeroAccountingContracts2.Setup.Request.Create
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.ImportSummaryObject {
        try await self.contract.setup.create(headers, request)
    }
}
