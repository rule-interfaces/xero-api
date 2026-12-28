public import Byte
public import Coder
public import IETF_RFC_9562
public import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path.CreditNote {
    public struct FileName: Sendable {
        package let contract: XeroAccountingContracts.API
        package let creditNoteId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let fileName: String
    }
}

extension Xero.Accounting.Path.CreditNote {
    public func fileName(_ fileName: String) -> Xero.Accounting.Path.CreditNote.FileName { .init(contract: contract, creditNoteId: creditNoteId, fileName: fileName) }
}

extension Xero.Accounting.Path.CreditNote.FileName {
    public func get(contentType: String) async throws(Xero.Accounting.Failure) -> [Byte] {
        try await self.contract.creditNotes.attachments.get(
            creditNoteId: self.creditNoteId,
            fileName: self.fileName,
            XeroAccountingContracts1.CreditNotes.Attachments.Request.GetCreditNoteIdFileNameHeaders(contentType: contentType)
        )
    }

    public func update(_ headers: XeroAccountingContracts1.CreditNotes.Attachments.Request.UpdateHeaders, _ request: [Byte]) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Attachments {
        try await self.contract.creditNotes.attachments.update(creditNoteId: self.creditNoteId, fileName: self.fileName, headers, request)
    }

    public func create(
        _ query: XeroAccountingContracts1.CreditNotes.Attachments.Request.CreateQuery,
        _ headers: XeroAccountingContracts1.CreditNotes.Attachments.Request.CreateHeaders,
        _ request: [Byte]
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Attachments {
        try await self.contract.creditNotes.attachments.create(creditNoteId: self.creditNoteId, fileName: self.fileName, query, headers, request)
    }
}
