public import Coder
public import IETF_RFC_3339
import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct Receipts: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path {
    public var receipts: Xero.Accounting.Path.Receipts { .init(contract: contract) }
}

extension Xero.Accounting.Path.Receipts {
    public func list(
        where: String? = nil,
        order: String? = nil,
        unitdp: Int64? = nil,
        ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Receipts {
        try await self.contract.receipts.list(
            XeroAccountingContracts2.Receipts.Request.ListQuery(where: `where`, order: order, unitdp: unitdp),
            XeroAccountingContracts2.Receipts.Request.ListHeaders(ifModifiedSince: ifModifiedSince)
        )
    }

    public func create(unitdp: Int64? = nil, receipts: [Xero.Accounting.Receipt]? = nil, idempotencyKey: String? = nil) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Receipts {
        try await self.contract.receipts.create(
            XeroAccountingContracts2.Receipts.Request.CreateQuery(unitdp: unitdp),
            XeroAccountingContracts2.Receipts.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts2.Receipts.Request.Create(receipts: receipts)
        )
    }
}
