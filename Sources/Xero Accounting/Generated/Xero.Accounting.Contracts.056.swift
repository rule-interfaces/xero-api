public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct BankTransfer: Sendable {
        package let contract: XeroAccountingContracts.API
        package let bankTransferId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path {
    public func bankTransfer(_ bankTransferId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Accounting.Path.BankTransfer { .init(contract: contract, bankTransferId: bankTransferId) }
}

extension Xero.Accounting.Path.BankTransfer {
    public func get() async throws(Xero.Accounting.Failure) -> Xero.Accounting.BankTransfers { try await self.contract.bankTransfers.get(bankTransferId: self.bankTransferId) }

    public func delete(status: String, idempotencyKey: String? = nil) async throws(Xero.Accounting.Failure) -> Xero.Accounting.BankTransfers {
        try await self.contract.bankTransfers.delete(
            bankTransferId: self.bankTransferId,
            XeroAccountingContracts1.BankTransfers.Request.DeleteBankTransferIdHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts1.BankTransfers.Request.DeleteBankTransferId(status: status)
        )
    }
}
