public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_IETF_RFC_4122
public import IETF_RFC_3339
public import IETF_RFC_9562
import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct Contacts: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path {
    public var contacts: Xero.Accounting.Path.Contacts { .init(contract: contract) }
}

extension Xero.Accounting.Path.Contacts {
    public func list(
        where: String? = nil,
        order: String? = nil,
        ids: Xero.Accounting.Joined<Coder::Coder.Text<IETF.RFC.`9562`.UUID>>? = nil,
        page: Int64? = nil,
        includeArchived: Bool? = nil,
        summaryOnly: Bool? = nil,
        searchTerm: String? = nil,
        pageSize: Int64? = nil,
        ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Contacts {
        try await self.contract.contacts.list(
            XeroAccountingContracts1.Contacts.Request.ListQuery(
                where: `where`,
                order: order,
                ids: ids,
                page: page,
                includeArchived: includeArchived,
                summaryOnly: summaryOnly,
                searchTerm: searchTerm,
                pageSize: pageSize
            ),
            XeroAccountingContracts1.Contacts.Request.ListHeaders(ifModifiedSince: ifModifiedSince)
        )
    }

    public func updateOrCreate(
        summarizeErrors: Bool? = nil,
        pagination: Xero.Accounting.Pagination? = nil,
        warnings: [Xero.Accounting.ValidationError]? = nil,
        contacts: [Xero.Accounting.Contact]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Contacts {
        try await self.contract.contacts.updateOrCreate(
            XeroAccountingContracts1.Contacts.Request.UpdateOrCreateQuery(summarizeErrors: summarizeErrors),
            XeroAccountingContracts1.Contacts.Request.UpdateOrCreateHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts1.Contacts.Request.UpdateOrCreate(pagination: pagination, warnings: warnings, contacts: contacts)
        )
    }

    public func create(
        summarizeErrors: Bool? = nil,
        pagination: Xero.Accounting.Pagination? = nil,
        warnings: [Xero.Accounting.ValidationError]? = nil,
        contacts: [Xero.Accounting.Contact]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Contacts {
        try await self.contract.contacts.create(
            XeroAccountingContracts1.Contacts.Request.CreateQuery(summarizeErrors: summarizeErrors),
            XeroAccountingContracts1.Contacts.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts1.Contacts.Request.Create(pagination: pagination, warnings: warnings, contacts: contacts)
        )
    }
}
