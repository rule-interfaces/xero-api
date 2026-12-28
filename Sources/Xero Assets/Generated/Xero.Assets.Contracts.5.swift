public import Xero_Assets_Types

extension Xero.Assets {
    public struct Path: Sendable {
        package let contract: XeroAssetsContracts.API

        public init(_ api: XeroAssetsContracts.API) { contract = api }
    }
}
