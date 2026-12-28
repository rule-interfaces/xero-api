public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path.BankTransaction {
    public struct Attachments: Sendable {
        package let contract: XeroAccountingContracts.API
        package let bankTransactionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path.BankTransaction {
    public var attachments: Xero.Accounting.Path.BankTransaction.Attachments { .init(contract: contract, bankTransactionId: bankTransactionId) }
}

extension Xero.Accounting.Path.BankTransaction.Attachments {
    public func list() async throws(Xero.Accounting.Failure) -> Xero.Accounting.Attachments { try await self.contract.bankTransactions.attachments.list(bankTransactionId: self.bankTransactionId) }
}
