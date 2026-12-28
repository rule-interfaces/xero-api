public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path.ManualJournal {
    public struct Attachments: Sendable {
        package let contract: XeroAccountingContracts.API
        package let manualJournalId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path.ManualJournal {
    public var attachments: Xero.Accounting.Path.ManualJournal.Attachments { .init(contract: contract, manualJournalId: manualJournalId) }
}

extension Xero.Accounting.Path.ManualJournal.Attachments {
    public func list() async throws(Xero.Accounting.Failure) -> Xero.Accounting.Attachments { try await self.contract.manualJournals.attachments.list(manualJournalId: self.manualJournalId) }
}
