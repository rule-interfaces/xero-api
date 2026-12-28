public import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct Currencies: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path {
    public var currencies: Xero.Accounting.Path.Currencies { .init(contract: contract) }
}

extension Xero.Accounting.Path.Currencies {
    public func list(where: String? = nil, order: String? = nil) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Currencies {
        try await self.contract.currencies.list(XeroAccountingContracts1.Currencies.Request.ListQuery(where: `where`, order: order))
    }

    public func create(
        _ headers: XeroAccountingContracts1.Currencies.Request.CreateHeaders,
        _ request: XeroAccountingContracts1.Currencies.Request.Create
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Currencies {
        try await self.contract.currencies.create(headers, request)
    }
}
