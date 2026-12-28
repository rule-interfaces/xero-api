public import Coder
public import IETF_RFC_9562
public import Xero_Accounting_Contracts_1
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
        _ query: XeroAccountingContracts1.CreditNotes.Request.UpdateQuery,
        _ headers: XeroAccountingContracts1.CreditNotes.Request.UpdateHeaders,
        _ request: XeroAccountingContracts1.CreditNotes.Request.Update
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.CreditNotes {
        try await self.contract.creditNotes.update(creditNoteId: self.creditNoteId, query, headers, request)
    }
}
