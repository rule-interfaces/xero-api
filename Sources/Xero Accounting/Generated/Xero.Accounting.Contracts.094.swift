import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct JournalNumber: Sendable {
        package let contract: XeroAccountingContracts.API
        package let journalNumber: Int64
    }
}

extension Xero.Accounting.Path {
    public func journalNumber(_ journalNumber: Int64) -> Xero.Accounting.Path.JournalNumber { .init(contract: contract, journalNumber: journalNumber) }
}

extension Xero.Accounting.Path.JournalNumber {
    public func get() async throws(Xero.Accounting.Failure) -> Xero.Accounting.Journals { try await self.contract.journals.get(journalNumber: self.journalNumber) }
}
