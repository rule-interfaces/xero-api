public import Coder
public import IETF_RFC_9562
public import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct TrackingCategory: Sendable {
        package let contract: XeroAccountingContracts.API
        package let trackingCategoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path {
    public func trackingCategory(_ trackingCategoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Accounting.Path.TrackingCategory {
        .init(contract: contract, trackingCategoryId: trackingCategoryId)
    }
}

extension Xero.Accounting.Path.TrackingCategory {
    public func get() async throws(Xero.Accounting.Failure) -> Xero.Accounting.TrackingCategories { try await self.contract.trackingCategories.get(trackingCategoryId: self.trackingCategoryId) }

    public func update(
        _ headers: XeroAccountingContracts2.TrackingCategories.Request.UpdateHeaders,
        _ request: XeroAccountingContracts2.TrackingCategories.Request.Update
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.TrackingCategories {
        try await self.contract.trackingCategories.update(trackingCategoryId: self.trackingCategoryId, headers, request)
    }

    public func delete() async throws(Xero.Accounting.Failure) -> Xero.Accounting.TrackingCategories { try await self.contract.trackingCategories.delete(trackingCategoryId: self.trackingCategoryId) }
}
