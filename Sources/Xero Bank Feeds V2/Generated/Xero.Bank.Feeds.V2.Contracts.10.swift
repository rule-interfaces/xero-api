public import HTTP
public import HTTP_Router_Reply
public import Xero_Bank_Feeds_V2_Types

extension Xero.Bank.Feeds.V2.Path.FeedConnections {
    public struct DeleteRequests: Sendable {
        package let contract: XeroBankFeedsV2Contracts.API
    }
}

extension Xero.Bank.Feeds.V2.Path.FeedConnections {
    public var deleteRequests: Xero.Bank.Feeds.V2.Path.FeedConnections.DeleteRequests { .init(contract: contract) }
}

extension Xero.Bank.Feeds.V2.Path.FeedConnections.DeleteRequests {
    public func delete(items: [Xero.Bank.Feeds.V2.FeedConnectionToDelete]) async throws(Xero.Bank.Feeds.V2.Failure) -> Xero.Bank.Feeds.V2.BulkFeedConnectionResponse {
        try await self.contract.feedConnections.deleteRequests.delete(XeroBankFeedsV2Contracts.API.FeedConnections.DeleteRequests.Request.Delete(items: items)).body
    }

    public func deleteReply(
        items: [Xero.Bank.Feeds.V2.FeedConnectionToDelete]
    ) async throws(Xero.Bank.Feeds.V2.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Xero.Bank.Feeds.V2.BulkFeedConnectionResponse> {
        try await self.contract.feedConnections.deleteRequests.delete(XeroBankFeedsV2Contracts.API.FeedConnections.DeleteRequests.Request.Delete(items: items))
    }
}
