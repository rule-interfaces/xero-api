public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path.BankTransfer {
    public struct Attachments: Sendable {
        package let contract: XeroAccountingContracts.API
        package let bankTransferId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path.BankTransfer {
    public var attachments: Xero.Accounting.Path.BankTransfer.Attachments { .init(contract: contract, bankTransferId: bankTransferId) }
}

extension Xero.Accounting.Path.BankTransfer.Attachments {
    public func list() async throws(Xero.Accounting.Failure) -> Xero.Accounting.Attachments { try await self.contract.bankTransfers.attachments.list(bankTransferId: self.bankTransferId) }
}
