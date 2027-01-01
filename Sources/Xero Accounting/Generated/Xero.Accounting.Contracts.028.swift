public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct Quotes: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path {
    public var quotes: Xero.Accounting.Path.Quotes { .init(contract: contract) }
}

extension Xero.Accounting.Path.Quotes {
    public func list(
        dateFrom: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        dateTo: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        expiryDateFrom: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        expiryDateTo: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        contactId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        status: String? = nil,
        page: Int64? = nil,
        order: String? = nil,
        quoteNumber: String? = nil,
        ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Quotes {
        try await self.contract.quotes.list(
            XeroAccountingContracts2.Quotes.Request.ListQuery(
                dateFrom: dateFrom,
                dateTo: dateTo,
                expiryDateFrom: expiryDateFrom,
                expiryDateTo: expiryDateTo,
                contactId: contactId,
                status: status,
                page: page,
                order: order,
                quoteNumber: quoteNumber
            ),
            XeroAccountingContracts2.Quotes.Request.ListHeaders(ifModifiedSince: ifModifiedSince)
        )
    }

    public func updateOrCreate(summarizeErrors: Bool? = nil, quotes: [Xero.Accounting.Quote]? = nil, idempotencyKey: String? = nil) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Quotes {
        try await self.contract.quotes.updateOrCreate(
            XeroAccountingContracts2.Quotes.Request.UpdateOrCreateQuery(summarizeErrors: summarizeErrors),
            XeroAccountingContracts2.Quotes.Request.UpdateOrCreateHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts2.Quotes.Request.UpdateOrCreate(quotes: quotes)
        )
    }

    public func create(summarizeErrors: Bool? = nil, quotes: [Xero.Accounting.Quote]? = nil, idempotencyKey: String? = nil) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Quotes {
        try await self.contract.quotes.create(
            XeroAccountingContracts2.Quotes.Request.CreateQuery(summarizeErrors: summarizeErrors),
            XeroAccountingContracts2.Quotes.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts2.Quotes.Request.Create(quotes: quotes)
        )
    }
}
