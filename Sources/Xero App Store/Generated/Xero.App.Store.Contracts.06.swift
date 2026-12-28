public import Xero_App_Store_Types

extension Xero.App.Store {
    public struct Path: Sendable {
        package let contract: XeroAppStoreContracts.API

        public init(_ api: XeroAppStoreContracts.API) { contract = api }
    }
}
