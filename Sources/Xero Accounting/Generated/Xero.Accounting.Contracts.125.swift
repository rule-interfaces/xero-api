public import Byte
public import Coder
public import IETF_RFC_9562
public import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path.Quote {
    public struct FileName: Sendable {
        package let contract: XeroAccountingContracts.API
        package let quoteId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let fileName: String
    }
}

extension Xero.Accounting.Path.Quote {
    public func fileName(_ fileName: String) -> Xero.Accounting.Path.Quote.FileName { .init(contract: contract, quoteId: quoteId, fileName: fileName) }
}

extension Xero.Accounting.Path.Quote.FileName {
    public func get(contentType: String) async throws(Xero.Accounting.Failure) -> [Byte] {
        try await self.contract.quotes.attachments.get(
            quoteId: self.quoteId,
            fileName: self.fileName,
            XeroAccountingContracts2.Quotes.Attachments.Request.GetQuoteIdFileNameHeaders(contentType: contentType)
        )
    }

    public func update(_ headers: XeroAccountingContracts2.Quotes.Attachments.Request.UpdateHeaders, _ request: [Byte]) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Attachments {
        try await self.contract.quotes.attachments.update(quoteId: self.quoteId, fileName: self.fileName, headers, request)
    }

    public func create(_ headers: XeroAccountingContracts2.Quotes.Attachments.Request.CreateHeaders, _ request: [Byte]) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Attachments {
        try await self.contract.quotes.attachments.create(quoteId: self.quoteId, fileName: self.fileName, headers, request)
    }
}
