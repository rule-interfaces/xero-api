public import Coder
public import IETF_RFC_9562
public import Xero_Accounting_Contracts_2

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
        trackingCategoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        trackingOptionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        name: String? = nil,
        option: String? = nil,
        status: XeroAccountingContracts2.TrackingCategories.Request.Create.Status? = nil,
        options: [Xero.Accounting.TrackingOption]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.TrackingCategories {
        try await self.contract.trackingCategories.create(
            XeroAccountingContracts2.TrackingCategories.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts2.TrackingCategories.Request.Create(
                trackingCategoryId: trackingCategoryId,
                trackingOptionId: trackingOptionId,
                name: name,
                option: option,
                status: status,
                options: options
            )
        )
    }
}
