public import Coder
public import IETF_RFC_9562
public import Xero_Bank_Feeds_V2_Types

extension Xero.Bank.Feeds.V2.Path {
    public struct FeedConnection: Sendable {
        package let contract: XeroBankFeedsV2Contracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Bank.Feeds.V2.Path {
    public func feedConnection(_ id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Bank.Feeds.V2.Path.FeedConnection { .init(contract: contract, id: id) }
}

extension Xero.Bank.Feeds.V2.Path.FeedConnection {
    public func get() async throws(Xero.Bank.Feeds.V2.Failure) -> Xero.Bank.Feeds.V2.FeedConnection { try await self.contract.feedConnections.get(id: self.id) }
}
