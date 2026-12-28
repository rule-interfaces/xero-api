public import Coder
public import IETF_RFC_9562
public import Xero_Bank_Feeds_Types

extension Xero.Bank.Feeds.Path {
    public struct FeedConnection: Sendable {
        package let contract: XeroBankFeedsContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Bank.Feeds.Path {
    public func feedConnection(_ id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Bank.Feeds.Path.FeedConnection { .init(contract: contract, id: id) }
}

extension Xero.Bank.Feeds.Path.FeedConnection {
    public func get() async throws(Xero.Bank.Feeds.Failure) -> Xero.Bank.Feeds.FeedConnection { try await self.contract.feedConnections.get(id: self.id) }
}
