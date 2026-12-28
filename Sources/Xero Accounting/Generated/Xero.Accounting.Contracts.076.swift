public import Byte
public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path.CreditNote {
    public struct Pdf: Sendable {
        package let contract: XeroAccountingContracts.API
        package let creditNoteId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path.CreditNote {
    public var pdf: Xero.Accounting.Path.CreditNote.Pdf { .init(contract: contract, creditNoteId: creditNoteId) }
}

extension Xero.Accounting.Path.CreditNote.Pdf {
    public func get() async throws(Xero.Accounting.Failure) -> [Byte] { try await self.contract.creditNotes.pdf.get(creditNoteId: self.creditNoteId) }
}
