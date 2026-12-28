public import Byte
public import Coder
public import IETF_RFC_9562
public import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path.Receipt {
    public struct FileName: Sendable {
        package let contract: XeroAccountingContracts.API
        package let receiptId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let fileName: String
    }
}

extension Xero.Accounting.Path.Receipt {
    public func fileName(_ fileName: String) -> Xero.Accounting.Path.Receipt.FileName { .init(contract: contract, receiptId: receiptId, fileName: fileName) }
}

extension Xero.Accounting.Path.Receipt.FileName {
    public func get(contentType: String) async throws(Xero.Accounting.Failure) -> [Byte] {
        try await self.contract.receipts.attachments.get(
            receiptId: self.receiptId,
            fileName: self.fileName,
            XeroAccountingContracts2.Receipts.Attachments.Request.GetReceiptIdFileNameHeaders(contentType: contentType)
        )
    }

    public func update(_ headers: XeroAccountingContracts2.Receipts.Attachments.Request.UpdateHeaders, _ request: [Byte]) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Attachments {
        try await self.contract.receipts.attachments.update(receiptId: self.receiptId, fileName: self.fileName, headers, request)
    }

    public func create(_ headers: XeroAccountingContracts2.Receipts.Attachments.Request.CreateHeaders, _ request: [Byte]) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Attachments {
        try await self.contract.receipts.attachments.create(receiptId: self.receiptId, fileName: self.fileName, headers, request)
    }
}
