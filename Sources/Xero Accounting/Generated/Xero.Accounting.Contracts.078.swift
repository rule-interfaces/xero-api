public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path.CreditNote {
    public struct History: Sendable {
        package let contract: XeroAccountingContracts.API
        package let creditNoteId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path.CreditNote {
    public var history: Xero.Accounting.Path.CreditNote.History { .init(contract: contract, creditNoteId: creditNoteId) }
}

extension Xero.Accounting.Path.CreditNote.History {
    public func list() async throws(Xero.Accounting.Failure) -> Xero.Accounting.HistoryRecords { try await self.contract.creditNotes.history.list(creditNoteId: self.creditNoteId) }

    public func create(historyRecords: [Xero.Accounting.HistoryRecord]? = nil, idempotencyKey: String? = nil) async throws(Xero.Accounting.Failure) -> Xero.Accounting.HistoryRecords {
        try await self.contract.creditNotes.history.create(
            creditNoteId: self.creditNoteId,
            XeroAccountingContracts1.CreditNotes.History.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts1.CreditNotes.History.Request.Create(historyRecords: historyRecords)
        )
    }
}
