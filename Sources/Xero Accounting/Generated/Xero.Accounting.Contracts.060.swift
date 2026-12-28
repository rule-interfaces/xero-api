public import Byte
public import Coder
public import IETF_RFC_9562
public import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path.BankTransfer {
    public struct FileName: Sendable {
        package let contract: XeroAccountingContracts.API
        package let bankTransferId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let fileName: String
    }
}

extension Xero.Accounting.Path.BankTransfer {
    public func fileName(_ fileName: String) -> Xero.Accounting.Path.BankTransfer.FileName { .init(contract: contract, bankTransferId: bankTransferId, fileName: fileName) }
}

extension Xero.Accounting.Path.BankTransfer.FileName {
    public func get(contentType: String) async throws(Xero.Accounting.Failure) -> [Byte] {
        try await self.contract.bankTransfers.attachments.get(
            bankTransferId: self.bankTransferId,
            fileName: self.fileName,
            XeroAccountingContracts1.BankTransfers.Attachments.Request.GetBankTransferIdFileNameHeaders(contentType: contentType)
        )
    }

    public func update(_ headers: XeroAccountingContracts1.BankTransfers.Attachments.Request.UpdateHeaders, _ request: [Byte]) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Attachments {
        try await self.contract.bankTransfers.attachments.update(bankTransferId: self.bankTransferId, fileName: self.fileName, headers, request)
    }

    public func create(_ headers: XeroAccountingContracts1.BankTransfers.Attachments.Request.CreateHeaders, _ request: [Byte]) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Attachments {
        try await self.contract.bankTransfers.attachments.create(bankTransferId: self.bankTransferId, fileName: self.fileName, headers, request)
    }
}
