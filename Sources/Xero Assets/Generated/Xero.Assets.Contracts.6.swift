public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Xero_Assets_Types

extension Xero.Assets.Path {
    public struct Assets: Sendable {
        package let contract: XeroAssetsContracts.API
    }
}

extension Xero.Assets.Path {
    public var assets: Xero.Assets.Path.Assets { .init(contract: contract) }
}

extension Xero.Assets.Path.Assets {
    public func list(
        status: XeroAssetsContracts.API.Assets.Request.ListQuery.Status,
        page: Int64? = nil,
        pageSize: Int64? = nil,
        orderBy: XeroAssetsContracts.API.Assets.Request.ListQuery.OrderBy? = nil,
        sortDirection: XeroAssetsContracts.API.Assets.Request.ListQuery.SortDirection? = nil,
        filterBy: String? = nil
    ) async throws(Xero.Assets.Failure) -> Xero.Assets.Assets {
        try await self.contract.assets.list(
            XeroAssetsContracts.API.Assets.Request.ListQuery(status: status, page: page, pageSize: pageSize, orderBy: orderBy, sortDirection: sortDirection, filterBy: filterBy)
        )
    }

    public func create(
        assetName: String,
        assetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        assetTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        assetNumber: String? = nil,
        purchaseDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        purchasePrice: Double? = nil,
        disposalDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        disposalPrice: Double? = nil,
        assetStatus: XeroAssetsContracts.API.Assets.Request.Create.AssetStatus? = nil,
        warrantyExpiryDate: String? = nil,
        serialNumber: String? = nil,
        bookDepreciationSetting: Xero.Assets.BookDepreciationSetting? = nil,
        bookDepreciationDetail: Xero.Assets.BookDepreciationDetail? = nil,
        canRollback: Bool? = nil,
        accountingBookValue: Double? = nil,
        isDeleteEnabledForDate: Bool? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Assets.Failure) -> Xero.Assets.Asset {
        try await self.contract.assets.create(
            XeroAssetsContracts.API.Assets.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroAssetsContracts.API.Assets.Request.Create(
                assetName: assetName,
                assetId: assetId,
                assetTypeId: assetTypeId,
                assetNumber: assetNumber,
                purchaseDate: purchaseDate,
                purchasePrice: purchasePrice,
                disposalDate: disposalDate,
                disposalPrice: disposalPrice,
                assetStatus: assetStatus,
                warrantyExpiryDate: warrantyExpiryDate,
                serialNumber: serialNumber,
                bookDepreciationSetting: bookDepreciationSetting,
                bookDepreciationDetail: bookDepreciationDetail,
                canRollback: canRollback,
                accountingBookValue: accountingBookValue,
                isDeleteEnabledForDate: isDeleteEnabledForDate
            )
        )
    }
}
