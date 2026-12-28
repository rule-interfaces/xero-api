public import Byte
public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path.BankTransaction {
    public struct Attachment: Sendable {
        package let contract: XeroAccountingContracts.API
        package let bankTransactionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let attachmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path.BankTransaction {
    public func attachment(_ attachmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Accounting.Path.BankTransaction.Attachment {
        .init(contract: contract, bankTransactionId: bankTransactionId, attachmentId: attachmentId)
    }
}

extension Xero.Accounting.Path.BankTransaction.Attachment {
    public func get(contentType: String) async throws(Xero.Accounting.Failure) -> [Byte] {
        try await self.contract.bankTransactions.attachments.get(
            bankTransactionId: self.bankTransactionId,
            attachmentId: self.attachmentId,
            XeroAccountingContracts1.BankTransactions.Attachments.Request.GetBankTransactionIdAttachmentIdHeaders(contentType: contentType)
        )
    }
}
