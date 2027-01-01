public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path.CreditNote {
    public struct Allocations: Sendable {
        package let contract: XeroAccountingContracts.API
        package let creditNoteId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path.CreditNote {
    public var allocations: Xero.Accounting.Path.CreditNote.Allocations { .init(contract: contract, creditNoteId: creditNoteId) }
}

extension Xero.Accounting.Path.CreditNote.Allocations {
    public func create(
        summarizeErrors: Bool? = nil,
        allocations: [Xero.Accounting.Allocation]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Allocations {
        try await self.contract.creditNotes.allocations.create(
            creditNoteId: self.creditNoteId,
            XeroAccountingContracts1.CreditNotes.Allocations.Request.CreateQuery(summarizeErrors: summarizeErrors),
            XeroAccountingContracts1.CreditNotes.Allocations.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts1.CreditNotes.Allocations.Request.Create(allocations: allocations)
        )
    }
}
