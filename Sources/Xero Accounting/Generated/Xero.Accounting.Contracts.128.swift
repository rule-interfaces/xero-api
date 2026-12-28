public import Coder
public import IETF_RFC_9562
public import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path.Receipt {
    public struct History: Sendable {
        package let contract: XeroAccountingContracts.API
        package let receiptId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path.Receipt {
    public var history: Xero.Accounting.Path.Receipt.History { .init(contract: contract, receiptId: receiptId) }
}

extension Xero.Accounting.Path.Receipt.History {
    public func list() async throws(Xero.Accounting.Failure) -> Xero.Accounting.HistoryRecords { try await self.contract.receipts.history.list(receiptId: self.receiptId) }

    public func create(
        _ headers: XeroAccountingContracts2.Receipts.History.Request.CreateHeaders,
        _ request: XeroAccountingContracts2.Receipts.History.Request.Create
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.HistoryRecords {
        try await self.contract.receipts.history.create(receiptId: self.receiptId, headers, request)
    }
}
