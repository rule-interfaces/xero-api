public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct Invoice: Sendable {
        package let contract: XeroAccountingContracts.API
        package let invoiceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path {
    public func invoice(_ invoiceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Accounting.Path.Invoice { .init(contract: contract, invoiceId: invoiceId) }
}

extension Xero.Accounting.Path.Invoice {
    public func get(unitdp: Int64? = nil) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Invoices {
        try await self.contract.invoices.get(invoiceId: self.invoiceId, XeroAccountingContracts1.Invoices.Request.GetQuery(unitdp: unitdp))
    }

    public func update(
        unitdp: Int64? = nil,
        allowBackorders: Bool? = nil,
        pagination: Xero.Accounting.Pagination? = nil,
        warnings: [Xero.Accounting.ValidationError]? = nil,
        invoices: [Xero.Accounting.Invoice]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Invoices {
        try await self.contract.invoices.update(
            invoiceId: self.invoiceId,
            XeroAccountingContracts1.Invoices.Request.UpdateQuery(unitdp: unitdp, allowBackorders: allowBackorders),
            XeroAccountingContracts1.Invoices.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts1.Invoices.Request.Update(pagination: pagination, warnings: warnings, invoices: invoices)
        )
    }

    public func email(status: String? = nil, idempotencyKey: String? = nil) async throws(Xero.Accounting.Failure) {
        try await self.contract.invoices.email(
            invoiceId: self.invoiceId,
            XeroAccountingContracts1.Invoices.Request.EmailHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts1.Invoices.Request.Email(status: status)
        )
    }
}
