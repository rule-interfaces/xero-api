public import Coder
public import IETF_RFC_9562
public import Xero_Accounting_Contracts_1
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
        _ query: XeroAccountingContracts1.Invoices.Request.UpdateQuery,
        _ headers: XeroAccountingContracts1.Invoices.Request.UpdateHeaders,
        _ request: XeroAccountingContracts1.Invoices.Request.Update
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Invoices {
        try await self.contract.invoices.update(invoiceId: self.invoiceId, query, headers, request)
    }

    public func email(_ headers: XeroAccountingContracts1.Invoices.Request.EmailHeaders, _ request: XeroAccountingContracts1.Invoices.Request.Email) async throws(Xero.Accounting.Failure) {
        try await self.contract.invoices.email(invoiceId: self.invoiceId, headers, request)
    }
}
