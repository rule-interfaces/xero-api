public import Coder
public import IETF_RFC_9562
public import Xero_App_Store_Types

extension Xero.App.Store.Path.Subscription {
    public struct Items: Sendable {
        package let contract: XeroAppStoreContracts.API
        package let subscriptionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.App.Store.Path.Subscription {
    public var items: Xero.App.Store.Path.Subscription.Items { .init(contract: contract, subscriptionId: subscriptionId) }
}
