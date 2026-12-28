public import Coder
public import IETF_RFC_9562
public import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path.Quote {
    public struct History: Sendable {
        package let contract: XeroAccountingContracts.API
        package let quoteId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path.Quote {
    public var history: Xero.Accounting.Path.Quote.History { .init(contract: contract, quoteId: quoteId) }
}

extension Xero.Accounting.Path.Quote.History {
    public func list() async throws(Xero.Accounting.Failure) -> Xero.Accounting.HistoryRecords { try await self.contract.quotes.history.list(quoteId: self.quoteId) }

    public func create(
        _ headers: XeroAccountingContracts2.Quotes.History.Request.CreateHeaders,
        _ request: XeroAccountingContracts2.Quotes.History.Request.Create
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.HistoryRecords {
        try await self.contract.quotes.history.create(quoteId: self.quoteId, headers, request)
    }
}
