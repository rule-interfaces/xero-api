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
        pagination: Xero.Bank.Feeds.Pagination? = nil,
        items: [Xero.Bank.Feeds.FeedConnection]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Bank.Feeds.Failure) -> Xero.Bank.Feeds.FeedConnections {
        try await self.contract.feedConnections.deleteRequests.delete(
            XeroBankFeedsContracts.API.FeedConnections.DeleteRequests.Request.DeleteHeaders(idempotencyKey: idempotencyKey),
            XeroBankFeedsContracts.API.FeedConnections.DeleteRequests.Request.Delete(pagination: pagination, items: items)
        )
    }
}
