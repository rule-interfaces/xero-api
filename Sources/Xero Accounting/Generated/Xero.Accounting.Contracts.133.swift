public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path.RepeatingInvoice {
    public struct History: Sendable {
        package let contract: XeroAccountingContracts.API
        package let repeatingInvoiceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path.RepeatingInvoice {
    public var history: Xero.Accounting.Path.RepeatingInvoice.History { .init(contract: contract, repeatingInvoiceId: repeatingInvoiceId) }
}

extension Xero.Accounting.Path.RepeatingInvoice.History {
    public func list() async throws(Xero.Accounting.Failure) -> Xero.Accounting.HistoryRecords { try await self.contract.repeatingInvoices.history.list(repeatingInvoiceId: self.repeatingInvoiceId) }

    public func create(historyRecords: [Xero.Accounting.HistoryRecord]? = nil, idempotencyKey: String? = nil) async throws(Xero.Accounting.Failure) -> Xero.Accounting.HistoryRecords {
        try await self.contract.repeatingInvoices.history.create(
            repeatingInvoiceId: self.repeatingInvoiceId,
            XeroAccountingContracts2.RepeatingInvoices.History.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts2.RepeatingInvoices.History.Request.Create(historyRecords: historyRecords)
        )
    }
}
