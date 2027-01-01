public import Coder
public import IETF_RFC_9562
public import Xero_Accounting_Contracts_2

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
        trackingCategoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        trackingOptionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        name: String? = nil,
        option: String? = nil,
        status: XeroAccountingContracts2.TrackingCategories.Request.Update.Status? = nil,
        options: [Xero.Accounting.TrackingOption]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.TrackingCategories {
        try await self.contract.trackingCategories.update(
            trackingCategoryId: self.trackingCategoryId,
            XeroAccountingContracts2.TrackingCategories.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts2.TrackingCategories.Request.Update(
                trackingCategoryId: trackingCategoryId,
                trackingOptionId: trackingOptionId,
                name: name,
                option: option,
                status: status,
                options: options
            )
        )
    }

    public func delete() async throws(Xero.Accounting.Failure) -> Xero.Accounting.TrackingCategories { try await self.contract.trackingCategories.delete(trackingCategoryId: self.trackingCategoryId) }
}
