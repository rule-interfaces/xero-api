public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_IETF_RFC_4122
public import IETF_RFC_3339
public import IETF_RFC_9562
import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct Invoices: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path {
    public var invoices: Xero.Accounting.Path.Invoices { .init(contract: contract) }
}

extension Xero.Accounting.Path.Invoices {
    public func list(
        where: String? = nil,
        order: String? = nil,
        ids: Xero.Accounting.Joined<Coder::Coder.Text<IETF.RFC.`9562`.UUID>>? = nil,
        invoiceNumbers: Xero.Accounting.Joined<String>? = nil,
        contactIds: Xero.Accounting.Joined<Coder::Coder.Text<IETF.RFC.`9562`.UUID>>? = nil,
        statuses: Xero.Accounting.Joined<String>? = nil,
        page: Int64? = nil,
        includeArchived: Bool? = nil,
        createdByMyApp: Bool? = nil,
        unitdp: Int64? = nil,
        summaryOnly: Bool? = nil,
        pageSize: Int64? = nil,
        searchTerm: String? = nil,
        ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Invoices {
        try await self.contract.invoices.list(
            XeroAccountingContracts1.Invoices.Request.ListQuery(
                where: `where`,
                order: order,
                ids: ids,
                invoiceNumbers: invoiceNumbers,
                contactIds: contactIds,
                statuses: statuses,
                page: page,
                includeArchived: includeArchived,
                createdByMyApp: createdByMyApp,
                unitdp: unitdp,
                summaryOnly: summaryOnly,
                pageSize: pageSize,
                searchTerm: searchTerm
            ),
            XeroAccountingContracts1.Invoices.Request.ListHeaders(ifModifiedSince: ifModifiedSince)
        )
    }

    public func updateOrCreate(
        summarizeErrors: Bool? = nil,
        unitdp: Int64? = nil,
        allowBackorders: Bool? = nil,
        pagination: Xero.Accounting.Pagination? = nil,
        warnings: [Xero.Accounting.ValidationError]? = nil,
        invoices: [Xero.Accounting.Invoice]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Invoices {
        try await self.contract.invoices.updateOrCreate(
            XeroAccountingContracts1.Invoices.Request.UpdateOrCreateQuery(summarizeErrors: summarizeErrors, unitdp: unitdp, allowBackorders: allowBackorders),
            XeroAccountingContracts1.Invoices.Request.UpdateOrCreateHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts1.Invoices.Request.UpdateOrCreate(pagination: pagination, warnings: warnings, invoices: invoices)
        )
    }

    public func create(
        summarizeErrors: Bool? = nil,
        unitdp: Int64? = nil,
        allowBackorders: Bool? = nil,
        pagination: Xero.Accounting.Pagination? = nil,
        warnings: [Xero.Accounting.ValidationError]? = nil,
        invoices: [Xero.Accounting.Invoice]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Invoices {
        try await self.contract.invoices.create(
            XeroAccountingContracts1.Invoices.Request.CreateQuery(summarizeErrors: summarizeErrors, unitdp: unitdp, allowBackorders: allowBackorders),
            XeroAccountingContracts1.Invoices.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts1.Invoices.Request.Create(pagination: pagination, warnings: warnings, invoices: invoices)
        )
    }
}
