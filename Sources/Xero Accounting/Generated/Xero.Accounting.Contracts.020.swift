public import Coder
public import IETF_RFC_3339
import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct ManualJournals: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path {
    public var manualJournals: Xero.Accounting.Path.ManualJournals { .init(contract: contract) }
}

extension Xero.Accounting.Path.ManualJournals {
    public func list(
        where: String? = nil,
        order: String? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil,
        ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.ManualJournals {
        try await self.contract.manualJournals.list(
            XeroAccountingContracts2.ManualJournals.Request.ListQuery(where: `where`, order: order, page: page, pageSize: pageSize),
            XeroAccountingContracts2.ManualJournals.Request.ListHeaders(ifModifiedSince: ifModifiedSince)
        )
    }

    public func updateOrCreate(
        summarizeErrors: Bool? = nil,
        pagination: Xero.Accounting.Pagination? = nil,
        warnings: [Xero.Accounting.ValidationError]? = nil,
        manualJournals: [Xero.Accounting.ManualJournal]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.ManualJournals {
        try await self.contract.manualJournals.updateOrCreate(
            XeroAccountingContracts2.ManualJournals.Request.UpdateOrCreateQuery(summarizeErrors: summarizeErrors),
            XeroAccountingContracts2.ManualJournals.Request.UpdateOrCreateHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts2.ManualJournals.Request.UpdateOrCreate(pagination: pagination, warnings: warnings, manualJournals: manualJournals)
        )
    }

    public func create(
        summarizeErrors: Bool? = nil,
        pagination: Xero.Accounting.Pagination? = nil,
        warnings: [Xero.Accounting.ValidationError]? = nil,
        manualJournals: [Xero.Accounting.ManualJournal]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.ManualJournals {
        try await self.contract.manualJournals.create(
            XeroAccountingContracts2.ManualJournals.Request.CreateQuery(summarizeErrors: summarizeErrors),
            XeroAccountingContracts2.ManualJournals.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts2.ManualJournals.Request.Create(pagination: pagination, warnings: warnings, manualJournals: manualJournals)
        )
    }
}
