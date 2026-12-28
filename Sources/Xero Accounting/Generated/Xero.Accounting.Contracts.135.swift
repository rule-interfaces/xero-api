public import Byte
public import Coder
public import IETF_RFC_9562
public import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path.RepeatingInvoice {
    public struct FileName: Sendable {
        package let contract: XeroAccountingContracts.API
        package let repeatingInvoiceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let fileName: String
    }
}

extension Xero.Accounting.Path.RepeatingInvoice {
    public func fileName(_ fileName: String) -> Xero.Accounting.Path.RepeatingInvoice.FileName { .init(contract: contract, repeatingInvoiceId: repeatingInvoiceId, fileName: fileName) }
}

extension Xero.Accounting.Path.RepeatingInvoice.FileName {
    public func get(contentType: String) async throws(Xero.Accounting.Failure) -> [Byte] {
        try await self.contract.repeatingInvoices.attachments.get(
            repeatingInvoiceId: self.repeatingInvoiceId,
            fileName: self.fileName,
            XeroAccountingContracts2.RepeatingInvoices.Attachments.Request.GetRepeatingInvoiceIdFileNameHeaders(contentType: contentType)
        )
    }

    public func update(
        _ headers: XeroAccountingContracts2.RepeatingInvoices.Attachments.Request.UpdateHeaders,
        _ request: [Byte]
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Attachments {
        try await self.contract.repeatingInvoices.attachments.update(repeatingInvoiceId: self.repeatingInvoiceId, fileName: self.fileName, headers, request)
    }

    public func create(
        _ headers: XeroAccountingContracts2.RepeatingInvoices.Attachments.Request.CreateHeaders,
        _ request: [Byte]
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Attachments {
        try await self.contract.repeatingInvoices.attachments.create(repeatingInvoiceId: self.repeatingInvoiceId, fileName: self.fileName, headers, request)
    }
}
