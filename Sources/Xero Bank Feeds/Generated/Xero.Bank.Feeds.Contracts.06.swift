public import Xero_Bank_Feeds_Types

extension Xero.Bank.Feeds.Path {
    public struct FeedConnections: Sendable {
        package let contract: XeroBankFeedsContracts.API
    }
}

extension Xero.Bank.Feeds.Path {
    public var feedConnections: Xero.Bank.Feeds.Path.FeedConnections { .init(contract: contract) }
}

extension Xero.Bank.Feeds.Path.FeedConnections {
    public func list(page: Int64? = nil, pageSize: Int64? = nil) async throws(Xero.Bank.Feeds.Failure) -> Xero.Bank.Feeds.FeedConnections {
        try await self.contract.feedConnections.list(XeroBankFeedsContracts.API.FeedConnections.Request.ListQuery(page: page, pageSize: pageSize))
    }

    public func create(
        _ headers: XeroBankFeedsContracts.API.FeedConnections.Request.CreateHeaders,
        _ request: XeroBankFeedsContracts.API.FeedConnections.Request.Create
    ) async throws(Xero.Bank.Feeds.Failure) -> Xero.Bank.Feeds.FeedConnections {
        try await self.contract.feedConnections.create(headers, request)
    }
}
