public import Coder
public import IETF_RFC_9562
public import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path.ManualJournal {
    public struct History: Sendable {
        package let contract: XeroAccountingContracts.API
        package let manualJournalId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path.ManualJournal {
    public var history: Xero.Accounting.Path.ManualJournal.History { .init(contract: contract, manualJournalId: manualJournalId) }
}

extension Xero.Accounting.Path.ManualJournal.History {
    public func list() async throws(Xero.Accounting.Failure) -> Xero.Accounting.HistoryRecords { try await self.contract.manualJournals.history.list(manualJournalId: self.manualJournalId) }

    public func create(
        _ headers: XeroAccountingContracts2.ManualJournals.History.Request.CreateHeaders,
        _ request: XeroAccountingContracts2.ManualJournals.History.Request.Create
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.HistoryRecords {
        try await self.contract.manualJournals.history.create(manualJournalId: self.manualJournalId, headers, request)
    }
}
