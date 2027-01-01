public import Coder
public import IETF_RFC_9562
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
        assetTypeName: String,
        bookDepreciationSetting: Xero.Assets.BookDepreciationSetting,
        assetTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        fixedAssetAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        depreciationExpenseAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        accumulatedDepreciationAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        locks: Int64? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Assets.Failure) -> Xero.Assets.AssetType {
        try await self.contract.assetTypes.create(
            XeroAssetsContracts.API.AssetTypes.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroAssetsContracts.API.AssetTypes.Request.Create(
                assetTypeName: assetTypeName,
                bookDepreciationSetting: bookDepreciationSetting,
                assetTypeId: assetTypeId,
                fixedAssetAccountId: fixedAssetAccountId,
                depreciationExpenseAccountId: depreciationExpenseAccountId,
                accumulatedDepreciationAccountId: accumulatedDepreciationAccountId,
                locks: locks
            )
        )
    }
}
