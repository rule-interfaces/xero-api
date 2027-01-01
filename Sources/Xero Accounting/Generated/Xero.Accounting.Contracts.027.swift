public import Coder
public import IETF_RFC_3339
public import Xero_Accounting_Contracts_2

extension Xero.Accounting.Path {
    public struct PurchaseOrders: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path {
    public var purchaseOrders: Xero.Accounting.Path.PurchaseOrders { .init(contract: contract) }
}

extension Xero.Accounting.Path.PurchaseOrders {
    public func list(
        status: XeroAccountingContracts2.PurchaseOrders.Request.ListQuery.Status? = nil,
        dateFrom: String? = nil,
        dateTo: String? = nil,
        order: String? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil,
        ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.PurchaseOrders {
        try await self.contract.purchaseOrders.list(
            XeroAccountingContracts2.PurchaseOrders.Request.ListQuery(status: status, dateFrom: dateFrom, dateTo: dateTo, order: order, page: page, pageSize: pageSize),
            XeroAccountingContracts2.PurchaseOrders.Request.ListHeaders(ifModifiedSince: ifModifiedSince)
        )
    }

    public func updateOrCreate(
        summarizeErrors: Bool? = nil,
        pagination: Xero.Accounting.Pagination? = nil,
        warnings: [Xero.Accounting.ValidationError]? = nil,
        purchaseOrders: [Xero.Accounting.PurchaseOrder]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.PurchaseOrders {
        try await self.contract.purchaseOrders.updateOrCreate(
            XeroAccountingContracts2.PurchaseOrders.Request.UpdateOrCreateQuery(summarizeErrors: summarizeErrors),
            XeroAccountingContracts2.PurchaseOrders.Request.UpdateOrCreateHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts2.PurchaseOrders.Request.UpdateOrCreate(pagination: pagination, warnings: warnings, purchaseOrders: purchaseOrders)
        )
    }

    public func create(
        summarizeErrors: Bool? = nil,
        pagination: Xero.Accounting.Pagination? = nil,
        warnings: [Xero.Accounting.ValidationError]? = nil,
        purchaseOrders: [Xero.Accounting.PurchaseOrder]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.PurchaseOrders {
        try await self.contract.purchaseOrders.create(
            XeroAccountingContracts2.PurchaseOrders.Request.CreateQuery(summarizeErrors: summarizeErrors),
            XeroAccountingContracts2.PurchaseOrders.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts2.PurchaseOrders.Request.Create(pagination: pagination, warnings: warnings, purchaseOrders: purchaseOrders)
        )
    }
}
