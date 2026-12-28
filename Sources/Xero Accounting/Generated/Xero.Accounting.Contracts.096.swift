public import Coder
public import IETF_RFC_9562
public import Xero_Accounting_Contracts_2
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
        _ headers: XeroAccountingContracts2.ManualJournals.Request.UpdateHeaders,
        _ request: XeroAccountingContracts2.ManualJournals.Request.Update
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.ManualJournals {
        try await self.contract.manualJournals.update(manualJournalId: self.manualJournalId, headers, request)
    }
}
