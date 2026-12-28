public import Xero_App_Store_Types

extension Xero.App.Store.Path {
    public struct Subscriptions: Sendable {
        package let contract: XeroAppStoreContracts.API
    }
}

extension Xero.App.Store.Path {
    public var subscriptions: Xero.App.Store.Path.Subscriptions { .init(contract: contract) }
}
