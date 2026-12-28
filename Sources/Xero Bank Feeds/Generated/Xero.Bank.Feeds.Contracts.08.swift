public import Xero_Bank_Feeds_Types

extension Xero.Bank.Feeds.Path {
    public struct Statements: Sendable {
        package let contract: XeroBankFeedsContracts.API
    }
}

extension Xero.Bank.Feeds.Path {
    public var statements: Xero.Bank.Feeds.Path.Statements { .init(contract: contract) }
}

extension Xero.Bank.Feeds.Path.Statements {
    public func list(
        _ query: XeroBankFeedsContracts.API.Statements.Request.ListQuery,
        _ headers: XeroBankFeedsContracts.API.Statements.Request.ListHeaders
    ) async throws(Xero.Bank.Feeds.Failure) -> Xero.Bank.Feeds.Statements {
        try await self.contract.statements.list(query, headers)
    }

    public func create(
        _ headers: XeroBankFeedsContracts.API.Statements.Request.CreateHeaders,
        _ request: XeroBankFeedsContracts.API.Statements.Request.Create
    ) async throws(Xero.Bank.Feeds.Failure) -> Xero.Bank.Feeds.Statements {
        try await self.contract.statements.create(headers, request)
    }
}
