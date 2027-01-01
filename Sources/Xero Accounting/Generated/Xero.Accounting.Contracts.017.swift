public import Coder
public import IETF_RFC_3339
import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct Items: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path {
    public var items: Xero.Accounting.Path.Items { .init(contract: contract) }
}

extension Xero.Accounting.Path.Items {
    public func list(
        where: String? = nil,
        order: String? = nil,
        unitdp: Int64? = nil,
        ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Items {
        try await self.contract.items.list(
            XeroAccountingContracts1.Items.Request.ListQuery(where: `where`, order: order, unitdp: unitdp),
            XeroAccountingContracts1.Items.Request.ListHeaders(ifModifiedSince: ifModifiedSince)
        )
    }

    public func updateOrCreate(
        summarizeErrors: Bool? = nil,
        unitdp: Int64? = nil,
        items: [Xero.Accounting.Item]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Items {
        try await self.contract.items.updateOrCreate(
            XeroAccountingContracts1.Items.Request.UpdateOrCreateQuery(summarizeErrors: summarizeErrors, unitdp: unitdp),
            XeroAccountingContracts1.Items.Request.UpdateOrCreateHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts1.Items.Request.UpdateOrCreate(items: items)
        )
    }

    public func create(
        summarizeErrors: Bool? = nil,
        unitdp: Int64? = nil,
        items: [Xero.Accounting.Item]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Items {
        try await self.contract.items.create(
            XeroAccountingContracts1.Items.Request.CreateQuery(summarizeErrors: summarizeErrors, unitdp: unitdp),
            XeroAccountingContracts1.Items.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts1.Items.Request.Create(items: items)
        )
    }
}
