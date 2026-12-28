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
        _ headers: XeroAssetsContracts.API.Assets.Request.CreateHeaders,
        _ request: XeroAssetsContracts.API.Assets.Request.Create
    ) async throws(Xero.Assets.Failure) -> Xero.Assets.Asset {
        try await self.contract.assets.create(headers, request)
    }
}
