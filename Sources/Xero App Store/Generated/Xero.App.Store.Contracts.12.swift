public import Coder
public import IETF_RFC_9562
public import Xero_App_Store_Types

extension Xero.App.Store.Path.Subscription.SubscriptionItem {
    public struct UsageRecords: Sendable {
        package let contract: XeroAppStoreContracts.API
        package let subscriptionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let subscriptionItemId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.App.Store.Path.Subscription.SubscriptionItem {
    public var usageRecords: Xero.App.Store.Path.Subscription.SubscriptionItem.UsageRecords { .init(contract: contract, subscriptionId: subscriptionId, subscriptionItemId: subscriptionItemId) }
}

extension Xero.App.Store.Path.Subscription.SubscriptionItem.UsageRecords {
    public func create(
        _ headers: XeroAppStoreContracts.API.Subscriptions.Items.UsageRecords.Request.CreateHeaders,
        _ request: XeroAppStoreContracts.API.Subscriptions.Items.UsageRecords.Request.Create
    ) async throws(Xero.App.Store.Failure) -> Xero.App.Store.UsageRecord {
        try await self.contract.subscriptions.items.usageRecords.create(subscriptionId: self.subscriptionId, subscriptionItemId: self.subscriptionItemId, headers, request)
    }
}
