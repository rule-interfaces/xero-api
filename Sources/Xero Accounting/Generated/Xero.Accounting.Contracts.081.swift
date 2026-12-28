public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path.CreditNote {
    public struct Allocation: Sendable {
        package let contract: XeroAccountingContracts.API
        package let creditNoteId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let allocationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path.CreditNote {
    public func allocation(_ allocationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Accounting.Path.CreditNote.Allocation {
        .init(contract: contract, creditNoteId: creditNoteId, allocationId: allocationId)
    }
}

extension Xero.Accounting.Path.CreditNote.Allocation {
    public func delete() async throws(Xero.Accounting.Failure) -> Xero.Accounting.Allocation {
        try await self.contract.creditNotes.allocations.delete(creditNoteId: self.creditNoteId, allocationId: self.allocationId)
    }
}
