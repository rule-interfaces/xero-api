public import HTTP
public import HTTP_Router_Interface
public import Interface

extension XeroAppStoreContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var subscriptions: XeroAppStoreContracts.API.Subscriptions { get }
        }
    }
}

extension XeroAppStoreContracts.API: HTTP.Interface {}
