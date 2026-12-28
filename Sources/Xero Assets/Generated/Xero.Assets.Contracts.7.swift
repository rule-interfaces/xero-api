public import Xero_Assets_Types

extension Xero.Assets.Path {
    public struct AssetTypes: Sendable {
        package let contract: XeroAssetsContracts.API
    }
}

extension Xero.Assets.Path {
    public var assetTypes: Xero.Assets.Path.AssetTypes { .init(contract: contract) }
}

extension Xero.Assets.Path.AssetTypes {
    public func list() async throws(Xero.Assets.Failure) -> [Xero.Assets.AssetType] { try await self.contract.assetTypes.list() }

    public func create(
        _ headers: XeroAssetsContracts.API.AssetTypes.Request.CreateHeaders,
        _ request: XeroAssetsContracts.API.AssetTypes.Request.Create
    ) async throws(Xero.Assets.Failure) -> Xero.Assets.AssetType {
        try await self.contract.assetTypes.create(headers, request)
    }
}
