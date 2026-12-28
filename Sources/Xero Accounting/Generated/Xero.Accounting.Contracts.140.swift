public import Coder
public import IETF_RFC_9562
public import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path.TrackingCategory {
    public struct TrackingOption: Sendable {
        package let contract: XeroAccountingContracts.API
        package let trackingCategoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let trackingOptionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path.TrackingCategory {
    public func trackingOption(_ trackingOptionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Accounting.Path.TrackingCategory.TrackingOption {
        .init(contract: contract, trackingCategoryId: trackingCategoryId, trackingOptionId: trackingOptionId)
    }
}

extension Xero.Accounting.Path.TrackingCategory.TrackingOption {
    public func update(
        _ headers: XeroAccountingContracts2.TrackingCategories.Options.Request.UpdateHeaders,
        _ request: XeroAccountingContracts2.TrackingCategories.Options.Request.Update
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.TrackingOptions {
        try await self.contract.trackingCategories.options.update(trackingCategoryId: self.trackingCategoryId, trackingOptionId: self.trackingOptionId, headers, request)
    }

    public func delete() async throws(Xero.Accounting.Failure) -> Xero.Accounting.TrackingOptions {
        try await self.contract.trackingCategories.options.delete(trackingCategoryId: self.trackingCategoryId, trackingOptionId: self.trackingOptionId)
    }
}
