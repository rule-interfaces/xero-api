import Xero_Accounting_Contracts_2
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
        conversionDate: Xero.Accounting.ConversionDate? = nil,
        conversionBalances: [Xero.Accounting.ConversionBalances]? = nil,
        accounts: [Xero.Accounting.Account]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.ImportSummaryObject {
        try await self.contract.setup.create(
            XeroAccountingContracts2.Setup.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts2.Setup.Request.Create(conversionDate: conversionDate, conversionBalances: conversionBalances, accounts: accounts)
        )
    }
}
