public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct Receipt: Sendable {
        package let contract: XeroAccountingContracts.API
        package let receiptId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path {
    public func receipt(_ receiptId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Accounting.Path.Receipt { .init(contract: contract, receiptId: receiptId) }
}

extension Xero.Accounting.Path.Receipt {
    public func get(unitdp: Int64? = nil) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Receipts {
        try await self.contract.receipts.get(receiptId: self.receiptId, XeroAccountingContracts2.Receipts.Request.GetQuery(unitdp: unitdp))
    }

    public func update(unitdp: Int64? = nil, receipts: [Xero.Accounting.Receipt]? = nil, idempotencyKey: String? = nil) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Receipts {
        try await self.contract.receipts.update(
            receiptId: self.receiptId,
            XeroAccountingContracts2.Receipts.Request.UpdateQuery(unitdp: unitdp),
            XeroAccountingContracts2.Receipts.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts2.Receipts.Request.Update(receipts: receipts)
        )
    }
}
