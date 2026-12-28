public import Coder
public import IETF_RFC_9562
public import Xero_Accounting_Contracts_1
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

    public func update(
        _ query: XeroAccountingContracts1.Items.Request.UpdateQuery,
        _ headers: XeroAccountingContracts1.Items.Request.UpdateHeaders,
        _ request: XeroAccountingContracts1.Items.Request.Update
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Items {
        try await self.contract.items.update(itemId: self.itemId, query, headers, request)
    }

    public func delete() async throws(Xero.Accounting.Failure) { try await self.contract.items.delete(itemId: self.itemId) }
}
