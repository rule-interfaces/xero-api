public import Coder
public import IETF_RFC_9562
public import Xero_App_Store_Types

extension Xero.App.Store.Path.Subscription {
    public struct UsageRecords: Sendable {
        package let contract: XeroAppStoreContracts.API
        package let subscriptionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.App.Store.Path.Subscription {
    public var usageRecords: Xero.App.Store.Path.Subscription.UsageRecords { .init(contract: contract, subscriptionId: subscriptionId) }
}

extension Xero.App.Store.Path.Subscription.UsageRecords {
    public func list() async throws(Xero.App.Store.Failure) -> Xero.App.Store.UsageRecordsList { try await self.contract.subscriptions.usageRecords.list(subscriptionId: self.subscriptionId) }
}
