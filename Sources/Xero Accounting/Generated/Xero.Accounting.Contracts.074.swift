public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct CreditNote: Sendable {
        package let contract: XeroAccountingContracts.API
        package let creditNoteId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path {
    public func creditNote(_ creditNoteId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Accounting.Path.CreditNote { .init(contract: contract, creditNoteId: creditNoteId) }
}

extension Xero.Accounting.Path.CreditNote {
    public func get(unitdp: Int64? = nil) async throws(Xero.Accounting.Failure) -> Xero.Accounting.CreditNotes {
        try await self.contract.creditNotes.get(creditNoteId: self.creditNoteId, XeroAccountingContracts1.CreditNotes.Request.GetQuery(unitdp: unitdp))
    }

    public func update(
        unitdp: Int64? = nil,
        pagination: Xero.Accounting.Pagination? = nil,
        warnings: [Xero.Accounting.ValidationError]? = nil,
        creditNotes: [Xero.Accounting.CreditNote]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.CreditNotes {
        try await self.contract.creditNotes.update(
            creditNoteId: self.creditNoteId,
            XeroAccountingContracts1.CreditNotes.Request.UpdateQuery(unitdp: unitdp),
            XeroAccountingContracts1.CreditNotes.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts1.CreditNotes.Request.Update(pagination: pagination, warnings: warnings, creditNotes: creditNotes)
        )
    }
}
