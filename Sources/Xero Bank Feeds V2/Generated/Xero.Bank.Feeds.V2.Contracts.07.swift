public import Xero_Bank_Feeds_V2_Types

extension Xero.Bank.Feeds.V2.Path {
    public struct FeedConnections: Sendable {
        package let contract: XeroBankFeedsV2Contracts.API
    }
}

extension Xero.Bank.Feeds.V2.Path {
    public var feedConnections: Xero.Bank.Feeds.V2.Path.FeedConnections { .init(contract: contract) }
}

extension Xero.Bank.Feeds.V2.Path.FeedConnections {
    public func list(page: Int32? = nil, pageSize: Int32? = nil) async throws(Xero.Bank.Feeds.V2.Failure) -> Xero.Bank.Feeds.V2.PagedFeedConnections {
        try await self.contract.feedConnections.list(XeroBankFeedsV2Contracts.API.FeedConnections.Request.ListQuery(page: page, pageSize: pageSize))
    }
}
