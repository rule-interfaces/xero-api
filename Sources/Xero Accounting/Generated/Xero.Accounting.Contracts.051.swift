public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct BankTransaction: Sendable {
        package let contract: XeroAccountingContracts.API
        package let bankTransactionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path {
    public func bankTransaction(_ bankTransactionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Accounting.Path.BankTransaction {
        .init(contract: contract, bankTransactionId: bankTransactionId)
    }
}

extension Xero.Accounting.Path.BankTransaction {
    public func get(unitdp: Int64? = nil) async throws(Xero.Accounting.Failure) -> Xero.Accounting.BankTransactions {
        try await self.contract.bankTransactions.get(bankTransactionId: self.bankTransactionId, XeroAccountingContracts1.BankTransactions.Request.GetQuery(unitdp: unitdp))
    }

    public func update(
        unitdp: Int64? = nil,
        pagination: Xero.Accounting.Pagination? = nil,
        warnings: [Xero.Accounting.ValidationError]? = nil,
        bankTransactions: [Xero.Accounting.BankTransaction]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.BankTransactions {
        try await self.contract.bankTransactions.update(
            bankTransactionId: self.bankTransactionId,
            XeroAccountingContracts1.BankTransactions.Request.UpdateQuery(unitdp: unitdp),
            XeroAccountingContracts1.BankTransactions.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts1.BankTransactions.Request.Update(pagination: pagination, warnings: warnings, bankTransactions: bankTransactions)
        )
    }
}
