public import Coder
public import IETF_RFC_9562
public import Xero_App_Store_Types

extension Xero.App.Store.Path {
    public struct Subscription: Sendable {
        package let contract: XeroAppStoreContracts.API
        package let subscriptionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.App.Store.Path {
    public func subscription(_ subscriptionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.App.Store.Path.Subscription { .init(contract: contract, subscriptionId: subscriptionId) }
}

extension Xero.App.Store.Path.Subscription {
    public func get() async throws(Xero.App.Store.Failure) -> Xero.App.Store.Subscription { try await self.contract.subscriptions.get(subscriptionId: self.subscriptionId) }
}
