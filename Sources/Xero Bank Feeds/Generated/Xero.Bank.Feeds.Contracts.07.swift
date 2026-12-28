public import Xero_Bank_Feeds_Types

extension Xero.Bank.Feeds.Path.FeedConnections {
    public struct DeleteRequests: Sendable {
        package let contract: XeroBankFeedsContracts.API
    }
}

extension Xero.Bank.Feeds.Path.FeedConnections {
    public var deleteRequests: Xero.Bank.Feeds.Path.FeedConnections.DeleteRequests { .init(contract: contract) }
}

extension Xero.Bank.Feeds.Path.FeedConnections.DeleteRequests {
    public func delete(
        _ headers: XeroBankFeedsContracts.API.FeedConnections.DeleteRequests.Request.DeleteHeaders,
        _ request: XeroBankFeedsContracts.API.FeedConnections.DeleteRequests.Request.Delete
    ) async throws(Xero.Bank.Feeds.Failure) -> Xero.Bank.Feeds.FeedConnections {
        try await self.contract.feedConnections.deleteRequests.delete(headers, request)
    }
}
