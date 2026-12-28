public import Byte
public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path.BankTransfer {
    public struct Attachment: Sendable {
        package let contract: XeroAccountingContracts.API
        package let bankTransferId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let attachmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path.BankTransfer {
    public func attachment(_ attachmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Accounting.Path.BankTransfer.Attachment {
        .init(contract: contract, bankTransferId: bankTransferId, attachmentId: attachmentId)
    }
}

extension Xero.Accounting.Path.BankTransfer.Attachment {
    public func get(contentType: String) async throws(Xero.Accounting.Failure) -> [Byte] {
        try await self.contract.bankTransfers.attachments.get(
            bankTransferId: self.bankTransferId,
            attachmentId: self.attachmentId,
            XeroAccountingContracts1.BankTransfers.Attachments.Request.GetBankTransferIdAttachmentIdHeaders(contentType: contentType)
        )
    }
}
