public import Coder
public import IETF_RFC_9562
public import Xero_App_Store_Types

extension Xero.App.Store.Path.Subscription.SubscriptionItem {
    public struct UsageRecord: Sendable {
        package let contract: XeroAppStoreContracts.API
        package let subscriptionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let subscriptionItemId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let usageRecordId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.App.Store.Path.Subscription.SubscriptionItem {
    public func usageRecord(_ usageRecordId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.App.Store.Path.Subscription.SubscriptionItem.UsageRecord {
        .init(contract: contract, subscriptionId: subscriptionId, subscriptionItemId: subscriptionItemId, usageRecordId: usageRecordId)
    }
}

extension Xero.App.Store.Path.Subscription.SubscriptionItem.UsageRecord {
    public func replace(quantity: Int32, idempotencyKey: String? = nil) async throws(Xero.App.Store.Failure) -> Xero.App.Store.UsageRecord {
        try await self.contract.subscriptions.items.usageRecords.replace(
            subscriptionId: self.subscriptionId,
            subscriptionItemId: self.subscriptionItemId,
            usageRecordId: self.usageRecordId,
            XeroAppStoreContracts.API.Subscriptions.Items.UsageRecords.Request.ReplaceHeaders(idempotencyKey: idempotencyKey),
            XeroAppStoreContracts.API.Subscriptions.Items.UsageRecords.Request.Replace(quantity: quantity)
        )
    }
}
