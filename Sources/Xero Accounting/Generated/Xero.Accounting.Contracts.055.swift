public import Byte
public import Coder
public import IETF_RFC_9562
public import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path.BankTransaction {
    public struct FileName: Sendable {
        package let contract: XeroAccountingContracts.API
        package let bankTransactionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let fileName: String
    }
}

extension Xero.Accounting.Path.BankTransaction {
    public func fileName(_ fileName: String) -> Xero.Accounting.Path.BankTransaction.FileName { .init(contract: contract, bankTransactionId: bankTransactionId, fileName: fileName) }
}

extension Xero.Accounting.Path.BankTransaction.FileName {
    public func get(contentType: String) async throws(Xero.Accounting.Failure) -> [Byte] {
        try await self.contract.bankTransactions.attachments.get(
            bankTransactionId: self.bankTransactionId,
            fileName: self.fileName,
            XeroAccountingContracts1.BankTransactions.Attachments.Request.GetBankTransactionIdFileNameHeaders(contentType: contentType)
        )
    }

    public func update(_ headers: XeroAccountingContracts1.BankTransactions.Attachments.Request.UpdateHeaders, _ request: [Byte]) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Attachments {
        try await self.contract.bankTransactions.attachments.update(bankTransactionId: self.bankTransactionId, fileName: self.fileName, headers, request)
    }

    public func create(_ headers: XeroAccountingContracts1.BankTransactions.Attachments.Request.CreateHeaders, _ request: [Byte]) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Attachments {
        try await self.contract.bankTransactions.attachments.create(bankTransactionId: self.bankTransactionId, fileName: self.fileName, headers, request)
    }
}
