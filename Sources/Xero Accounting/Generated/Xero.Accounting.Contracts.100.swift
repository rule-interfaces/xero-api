public import Byte
public import Coder
public import IETF_RFC_9562
public import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path.ManualJournal {
    public struct FileName: Sendable {
        package let contract: XeroAccountingContracts.API
        package let manualJournalId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let fileName: String
    }
}

extension Xero.Accounting.Path.ManualJournal {
    public func fileName(_ fileName: String) -> Xero.Accounting.Path.ManualJournal.FileName { .init(contract: contract, manualJournalId: manualJournalId, fileName: fileName) }
}

extension Xero.Accounting.Path.ManualJournal.FileName {
    public func get(contentType: String) async throws(Xero.Accounting.Failure) -> [Byte] {
        try await self.contract.manualJournals.attachments.get(
            manualJournalId: self.manualJournalId,
            fileName: self.fileName,
            XeroAccountingContracts2.ManualJournals.Attachments.Request.GetManualJournalIdFileNameHeaders(contentType: contentType)
        )
    }

    public func update(_ headers: XeroAccountingContracts2.ManualJournals.Attachments.Request.UpdateHeaders, _ request: [Byte]) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Attachments {
        try await self.contract.manualJournals.attachments.update(manualJournalId: self.manualJournalId, fileName: self.fileName, headers, request)
    }

    public func create(_ headers: XeroAccountingContracts2.ManualJournals.Attachments.Request.CreateHeaders, _ request: [Byte]) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Attachments {
        try await self.contract.manualJournals.attachments.create(manualJournalId: self.manualJournalId, fileName: self.fileName, headers, request)
    }
}
