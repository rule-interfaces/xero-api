public import Coder
public import IETF_RFC_9562
public import Xero_Accounting_Contracts_1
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

    public func create(
        _ headers: XeroAccountingContracts1.BankTransactions.History.Request.CreateHeaders,
        _ request: XeroAccountingContracts1.BankTransactions.History.Request.Create
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.HistoryRecords {
        try await self.contract.bankTransactions.history.create(bankTransactionId: self.bankTransactionId, headers, request)
    }
}
