public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct Journal: Sendable {
        package let contract: XeroAccountingContracts.API
        package let journalId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path {
    public func journal(_ journalId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Accounting.Path.Journal { .init(contract: contract, journalId: journalId) }
}

extension Xero.Accounting.Path.Journal {
    public func get() async throws(Xero.Accounting.Failure) -> Xero.Accounting.Journals { try await self.contract.journals.get(journalId: self.journalId) }
}
