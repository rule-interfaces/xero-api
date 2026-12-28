public import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct TrackingCategories: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path {
    public var trackingCategories: Xero.Accounting.Path.TrackingCategories { .init(contract: contract) }
}

extension Xero.Accounting.Path.TrackingCategories {
    public func list(where: String? = nil, order: String? = nil, includeArchived: Bool? = nil) async throws(Xero.Accounting.Failure) -> Xero.Accounting.TrackingCategories {
        try await self.contract.trackingCategories.list(XeroAccountingContracts2.TrackingCategories.Request.ListQuery(where: `where`, order: order, includeArchived: includeArchived))
    }

    public func create(
        _ headers: XeroAccountingContracts2.TrackingCategories.Request.CreateHeaders,
        _ request: XeroAccountingContracts2.TrackingCategories.Request.Create
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.TrackingCategories {
        try await self.contract.trackingCategories.create(headers, request)
    }
}
