public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path.Item {
    public struct History: Sendable {
        package let contract: XeroAccountingContracts.API
        package let itemId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path.Item {
    public var history: Xero.Accounting.Path.Item.History { .init(contract: contract, itemId: itemId) }
}

extension Xero.Accounting.Path.Item.History {
    public func list() async throws(Xero.Accounting.Failure) -> Xero.Accounting.HistoryRecords { try await self.contract.items.history.list(itemId: self.itemId) }

    public func create(historyRecords: [Xero.Accounting.HistoryRecord]? = nil, idempotencyKey: String? = nil) async throws(Xero.Accounting.Failure) -> Xero.Accounting.HistoryRecords {
        try await self.contract.items.history.create(
            itemId: self.itemId,
            XeroAccountingContracts1.Items.History.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts1.Items.History.Request.Create(historyRecords: historyRecords)
        )
    }
}
