public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path.CreditNote {
    public struct Attachments: Sendable {
        package let contract: XeroAccountingContracts.API
        package let creditNoteId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path.CreditNote {
    public var attachments: Xero.Accounting.Path.CreditNote.Attachments { .init(contract: contract, creditNoteId: creditNoteId) }
}

extension Xero.Accounting.Path.CreditNote.Attachments {
    public func list() async throws(Xero.Accounting.Failure) -> Xero.Accounting.Attachments { try await self.contract.creditNotes.attachments.list(creditNoteId: self.creditNoteId) }
}
