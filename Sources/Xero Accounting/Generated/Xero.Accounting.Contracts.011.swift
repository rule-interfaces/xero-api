public import Coder
public import IETF_RFC_3339
import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct CreditNotes: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path {
    public var creditNotes: Xero.Accounting.Path.CreditNotes { .init(contract: contract) }
}

extension Xero.Accounting.Path.CreditNotes {
    public func list(
        where: String? = nil,
        order: String? = nil,
        page: Int64? = nil,
        unitdp: Int64? = nil,
        pageSize: Int64? = nil,
        ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.CreditNotes {
        try await self.contract.creditNotes.list(
            XeroAccountingContracts1.CreditNotes.Request.ListQuery(where: `where`, order: order, page: page, unitdp: unitdp, pageSize: pageSize),
            XeroAccountingContracts1.CreditNotes.Request.ListHeaders(ifModifiedSince: ifModifiedSince)
        )
    }

    public func updateOrCreate(
        summarizeErrors: Bool? = nil,
        unitdp: Int64? = nil,
        pagination: Xero.Accounting.Pagination? = nil,
        warnings: [Xero.Accounting.ValidationError]? = nil,
        creditNotes: [Xero.Accounting.CreditNote]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.CreditNotes {
        try await self.contract.creditNotes.updateOrCreate(
            XeroAccountingContracts1.CreditNotes.Request.UpdateOrCreateQuery(summarizeErrors: summarizeErrors, unitdp: unitdp),
            XeroAccountingContracts1.CreditNotes.Request.UpdateOrCreateHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts1.CreditNotes.Request.UpdateOrCreate(pagination: pagination, warnings: warnings, creditNotes: creditNotes)
        )
    }

    public func create(
        summarizeErrors: Bool? = nil,
        unitdp: Int64? = nil,
        pagination: Xero.Accounting.Pagination? = nil,
        warnings: [Xero.Accounting.ValidationError]? = nil,
        creditNotes: [Xero.Accounting.CreditNote]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.CreditNotes {
        try await self.contract.creditNotes.create(
            XeroAccountingContracts1.CreditNotes.Request.CreateQuery(summarizeErrors: summarizeErrors, unitdp: unitdp),
            XeroAccountingContracts1.CreditNotes.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts1.CreditNotes.Request.Create(pagination: pagination, warnings: warnings, creditNotes: creditNotes)
        )
    }
}
