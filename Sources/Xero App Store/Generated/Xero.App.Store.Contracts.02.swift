public import HTTP
public import HTTP_Router_Interface
public import Interface

extension XeroAppStoreContracts.API.Subscriptions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Items: Items.Interface, Sendable {
        public protocol Interface {
            var usageRecords: XeroAppStoreContracts.API.Subscriptions.Items.UsageRecords { get }
        }
    }
}

extension XeroAppStoreContracts.API.Subscriptions.Items: HTTP.Interface {}
