public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path.Invoice {
    public struct OnlineInvoice: Sendable {
        package let contract: XeroAccountingContracts.API
        package let invoiceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path.Invoice {
    public var onlineInvoice: Xero.Accounting.Path.Invoice.OnlineInvoice { .init(contract: contract, invoiceId: invoiceId) }
}

extension Xero.Accounting.Path.Invoice.OnlineInvoice {
    public func get() async throws(Xero.Accounting.Failure) -> Xero.Accounting.OnlineInvoices { try await self.contract.invoices.onlineInvoice.get(invoiceId: self.invoiceId) }
}
