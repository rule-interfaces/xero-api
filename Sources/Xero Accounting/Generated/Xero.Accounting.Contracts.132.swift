public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path.RepeatingInvoice {
    public struct Attachments: Sendable {
        package let contract: XeroAccountingContracts.API
        package let repeatingInvoiceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path.RepeatingInvoice {
    public var attachments: Xero.Accounting.Path.RepeatingInvoice.Attachments { .init(contract: contract, repeatingInvoiceId: repeatingInvoiceId) }
}

extension Xero.Accounting.Path.RepeatingInvoice.Attachments {
    public func list() async throws(Xero.Accounting.Failure) -> Xero.Accounting.Attachments { try await self.contract.repeatingInvoices.attachments.list(repeatingInvoiceId: self.repeatingInvoiceId) }
}
