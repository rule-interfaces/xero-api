public import Byte
public import Coder
public import IETF_RFC_9562
public import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path.Invoice {
    public struct FileName: Sendable {
        package let contract: XeroAccountingContracts.API
        package let invoiceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let fileName: String
    }
}

extension Xero.Accounting.Path.Invoice {
    public func fileName(_ fileName: String) -> Xero.Accounting.Path.Invoice.FileName { .init(contract: contract, invoiceId: invoiceId, fileName: fileName) }
}

extension Xero.Accounting.Path.Invoice.FileName {
    public func get(contentType: String) async throws(Xero.Accounting.Failure) -> [Byte] {
        try await self.contract.invoices.attachments.get(
            invoiceId: self.invoiceId,
            fileName: self.fileName,
            XeroAccountingContracts1.Invoices.Attachments.Request.GetInvoiceIdFileNameHeaders(contentType: contentType)
        )
    }

    public func update(_ headers: XeroAccountingContracts1.Invoices.Attachments.Request.UpdateHeaders, _ request: [Byte]) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Attachments {
        try await self.contract.invoices.attachments.update(invoiceId: self.invoiceId, fileName: self.fileName, headers, request)
    }

    public func create(
        _ query: XeroAccountingContracts1.Invoices.Attachments.Request.CreateQuery,
        _ headers: XeroAccountingContracts1.Invoices.Attachments.Request.CreateHeaders,
        _ request: [Byte]
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Attachments {
        try await self.contract.invoices.attachments.create(invoiceId: self.invoiceId, fileName: self.fileName, query, headers, request)
    }
}
