public import Coder
public import IETF_RFC_9562
public import Xero_Accounting_Contracts_2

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
        trackingOptionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        name: String? = nil,
        status: XeroAccountingContracts2.TrackingCategories.Options.Request.Create.Status? = nil,
        trackingCategoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.TrackingOptions {
        try await self.contract.trackingCategories.options.create(
            trackingCategoryId: self.trackingCategoryId,
            XeroAccountingContracts2.TrackingCategories.Options.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts2.TrackingCategories.Options.Request.Create(trackingOptionId: trackingOptionId, name: name, status: status, trackingCategoryId: trackingCategoryId)
        )
    }
}
