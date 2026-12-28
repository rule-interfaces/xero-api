public import Coder
public import IETF_RFC_9562
public import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path.TrackingCategory {
    public struct Options: Sendable {
        package let contract: XeroAccountingContracts.API
        package let trackingCategoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path.TrackingCategory {
    public var options: Xero.Accounting.Path.TrackingCategory.Options { .init(contract: contract, trackingCategoryId: trackingCategoryId) }
}

extension Xero.Accounting.Path.TrackingCategory.Options {
    public func create(
        _ headers: XeroAccountingContracts2.TrackingCategories.Options.Request.CreateHeaders,
        _ request: XeroAccountingContracts2.TrackingCategories.Options.Request.Create
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.TrackingOptions {
        try await self.contract.trackingCategories.options.create(trackingCategoryId: self.trackingCategoryId, headers, request)
    }
}
