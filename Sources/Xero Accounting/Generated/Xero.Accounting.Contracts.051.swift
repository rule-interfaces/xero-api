public import Coder
public import IETF_RFC_9562
public import Xero_Accounting_Contracts_1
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
        _ query: XeroAccountingContracts1.BankTransactions.Request.UpdateQuery,
        _ headers: XeroAccountingContracts1.BankTransactions.Request.UpdateHeaders,
        _ request: XeroAccountingContracts1.BankTransactions.Request.Update
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.BankTransactions {
        try await self.contract.bankTransactions.update(bankTransactionId: self.bankTransactionId, query, headers, request)
    }
}
