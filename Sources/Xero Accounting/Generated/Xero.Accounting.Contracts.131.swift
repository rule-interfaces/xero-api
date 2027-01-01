public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct RepeatingInvoice: Sendable {
        package let contract: XeroAccountingContracts.API
        package let repeatingInvoiceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path {
    public func repeatingInvoice(_ repeatingInvoiceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Accounting.Path.RepeatingInvoice {
        .init(contract: contract, repeatingInvoiceId: repeatingInvoiceId)
    }
}

extension Xero.Accounting.Path.RepeatingInvoice {
    public func get() async throws(Xero.Accounting.Failure) -> Xero.Accounting.RepeatingInvoices { try await self.contract.repeatingInvoices.get(repeatingInvoiceId: self.repeatingInvoiceId) }

    public func update(repeatingInvoices: [Xero.Accounting.RepeatingInvoice]? = nil, idempotencyKey: String? = nil) async throws(Xero.Accounting.Failure) -> Xero.Accounting.RepeatingInvoices {
        try await self.contract.repeatingInvoices.update(
            repeatingInvoiceId: self.repeatingInvoiceId,
            XeroAccountingContracts2.RepeatingInvoices.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts2.RepeatingInvoices.Request.Update(repeatingInvoices: repeatingInvoices)
        )
    }
}
