public import Byte
public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path.Invoice {
    public struct Pdf: Sendable {
        package let contract: XeroAccountingContracts.API
        package let invoiceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path.Invoice {
    public var pdf: Xero.Accounting.Path.Invoice.Pdf { .init(contract: contract, invoiceId: invoiceId) }
}

extension Xero.Accounting.Path.Invoice.Pdf {
    public func get() async throws(Xero.Accounting.Failure) -> [Byte] { try await self.contract.invoices.pdf.get(invoiceId: self.invoiceId) }
}
