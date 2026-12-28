public import Byte
public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path.Quote {
    public struct Attachment: Sendable {
        package let contract: XeroAccountingContracts.API
        package let quoteId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let attachmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path.Quote {
    public func attachment(_ attachmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Accounting.Path.Quote.Attachment {
        .init(contract: contract, quoteId: quoteId, attachmentId: attachmentId)
    }
}

extension Xero.Accounting.Path.Quote.Attachment {
    public func get(contentType: String) async throws(Xero.Accounting.Failure) -> [Byte] {
        try await self.contract.quotes.attachments.get(
            quoteId: self.quoteId,
            attachmentId: self.attachmentId,
            XeroAccountingContracts2.Quotes.Attachments.Request.GetQuoteIdAttachmentIdHeaders(contentType: contentType)
        )
    }
}
