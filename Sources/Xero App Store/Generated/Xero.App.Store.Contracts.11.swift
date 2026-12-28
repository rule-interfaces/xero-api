public import Coder
public import IETF_RFC_9562
public import Xero_App_Store_Types

extension Xero.App.Store.Path.Subscription {
    public struct SubscriptionItem: Sendable {
        package let contract: XeroAppStoreContracts.API
        package let subscriptionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let subscriptionItemId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.App.Store.Path.Subscription {
    public func subscriptionItem(_ subscriptionItemId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.App.Store.Path.Subscription.SubscriptionItem {
        .init(contract: contract, subscriptionId: subscriptionId, subscriptionItemId: subscriptionItemId)
    }
}
