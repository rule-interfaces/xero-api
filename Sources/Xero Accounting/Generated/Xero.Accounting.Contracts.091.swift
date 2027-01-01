public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct Item: Sendable {
        package let contract: XeroAccountingContracts.API
        package let itemId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path {
    public func item(_ itemId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Accounting.Path.Item { .init(contract: contract, itemId: itemId) }
}

extension Xero.Accounting.Path.Item {
    public func get(unitdp: Int64? = nil) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Items {
        try await self.contract.items.get(itemId: self.itemId, XeroAccountingContracts1.Items.Request.GetQuery(unitdp: unitdp))
    }

    public func update(unitdp: Int64? = nil, items: [Xero.Accounting.Item]? = nil, idempotencyKey: String? = nil) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Items {
        try await self.contract.items.update(
            itemId: self.itemId,
            XeroAccountingContracts1.Items.Request.UpdateQuery(unitdp: unitdp),
            XeroAccountingContracts1.Items.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts1.Items.Request.Update(items: items)
        )
    }

    public func delete() async throws(Xero.Accounting.Failure) { try await self.contract.items.delete(itemId: self.itemId) }
}
