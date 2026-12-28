public import Byte
public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path.Account {
    public struct Attachment: Sendable {
        package let contract: XeroAccountingContracts.API
        package let accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let attachmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path.Account {
    public func attachment(_ attachmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Accounting.Path.Account.Attachment {
        .init(contract: contract, accountId: accountId, attachmentId: attachmentId)
    }
}

extension Xero.Accounting.Path.Account.Attachment {
    public func get(contentType: String) async throws(Xero.Accounting.Failure) -> [Byte] {
        try await self.contract.accounts.attachments.get(
            accountId: self.accountId,
            attachmentId: self.attachmentId,
            XeroAccountingContracts1.Accounts.Attachments.Request.GetAccountIdAttachmentIdHeaders(contentType: contentType)
        )
    }
}
