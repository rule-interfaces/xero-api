public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path.BankTransaction {
    public struct History: Sendable {
        package let contract: XeroAccountingContracts.API
        package let bankTransactionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path.BankTransaction {
    public var history: Xero.Accounting.Path.BankTransaction.History { .init(contract: contract, bankTransactionId: bankTransactionId) }
}

extension Xero.Accounting.Path.BankTransaction.History {
    public func list() async throws(Xero.Accounting.Failure) -> Xero.Accounting.HistoryRecords { try await self.contract.bankTransactions.history.list(bankTransactionId: self.bankTransactionId) }

    public func create(historyRecords: [Xero.Accounting.HistoryRecord]? = nil, idempotencyKey: String? = nil) async throws(Xero.Accounting.Failure) -> Xero.Accounting.HistoryRecords {
        try await self.contract.bankTransactions.history.create(
            bankTransactionId: self.bankTransactionId,
            XeroAccountingContracts1.BankTransactions.History.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts1.BankTransactions.History.Request.Create(historyRecords: historyRecords)
        )
    }
}
