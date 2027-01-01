public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path.Invoice {
    public struct History: Sendable {
        package let contract: XeroAccountingContracts.API
        package let invoiceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path.Invoice {
    public var history: Xero.Accounting.Path.Invoice.History { .init(contract: contract, invoiceId: invoiceId) }
}

extension Xero.Accounting.Path.Invoice.History {
    public func list() async throws(Xero.Accounting.Failure) -> Xero.Accounting.HistoryRecords { try await self.contract.invoices.history.list(invoiceId: self.invoiceId) }

    public func create(historyRecords: [Xero.Accounting.HistoryRecord]? = nil, idempotencyKey: String? = nil) async throws(Xero.Accounting.Failure) -> Xero.Accounting.HistoryRecords {
        try await self.contract.invoices.history.create(
            invoiceId: self.invoiceId,
            XeroAccountingContracts1.Invoices.History.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts1.Invoices.History.Request.Create(historyRecords: historyRecords)
        )
    }
}
