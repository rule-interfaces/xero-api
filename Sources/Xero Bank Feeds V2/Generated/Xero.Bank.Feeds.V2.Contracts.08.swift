public import HTTP
public import HTTP_Router_Reply
public import Xero_Bank_Feeds_V2_Types

extension Xero.Bank.Feeds.V2.Path.FeedConnections {
    public struct ExistingAccount: Sendable {
        package let contract: XeroBankFeedsV2Contracts.API
    }
}

extension Xero.Bank.Feeds.V2.Path.FeedConnections {
    public var existingAccount: Xero.Bank.Feeds.V2.Path.FeedConnections.ExistingAccount { .init(contract: contract) }
}

extension Xero.Bank.Feeds.V2.Path.FeedConnections.ExistingAccount {
    public func create(items: [Xero.Bank.Feeds.V2.ExistingAccountFeedConnection]) async throws(Xero.Bank.Feeds.V2.Failure) -> Xero.Bank.Feeds.V2.BulkFeedConnectionResponse {
        try await self.contract.feedConnections.existingAccount.create(XeroBankFeedsV2Contracts.API.FeedConnections.ExistingAccount.Request.Create(items: items)).body
    }

    public func createReply(
        items: [Xero.Bank.Feeds.V2.ExistingAccountFeedConnection]
    ) async throws(Xero.Bank.Feeds.V2.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Xero.Bank.Feeds.V2.BulkFeedConnectionResponse> {
        try await self.contract.feedConnections.existingAccount.create(XeroBankFeedsV2Contracts.API.FeedConnections.ExistingAccount.Request.Create(items: items))
    }
}
