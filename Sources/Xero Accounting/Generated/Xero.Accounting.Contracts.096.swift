public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct ManualJournal: Sendable {
        package let contract: XeroAccountingContracts.API
        package let manualJournalId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path {
    public func manualJournal(_ manualJournalId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Accounting.Path.ManualJournal { .init(contract: contract, manualJournalId: manualJournalId) }
}

extension Xero.Accounting.Path.ManualJournal {
    public func get() async throws(Xero.Accounting.Failure) -> Xero.Accounting.ManualJournals { try await self.contract.manualJournals.get(manualJournalId: self.manualJournalId) }

    public func update(
        pagination: Xero.Accounting.Pagination? = nil,
        warnings: [Xero.Accounting.ValidationError]? = nil,
        manualJournals: [Xero.Accounting.ManualJournal]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.ManualJournals {
        try await self.contract.manualJournals.update(
            manualJournalId: self.manualJournalId,
            XeroAccountingContracts2.ManualJournals.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts2.ManualJournals.Request.Update(pagination: pagination, warnings: warnings, manualJournals: manualJournals)
        )
    }
}
