public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct Quote: Sendable {
        package let contract: XeroAccountingContracts.API
        package let quoteId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path {
    public func quote(_ quoteId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Accounting.Path.Quote { .init(contract: contract, quoteId: quoteId) }
}

extension Xero.Accounting.Path.Quote {
    public func get() async throws(Xero.Accounting.Failure) -> Xero.Accounting.Quotes { try await self.contract.quotes.get(quoteId: self.quoteId) }

    public func update(quotes: [Xero.Accounting.Quote]? = nil, idempotencyKey: String? = nil) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Quotes {
        try await self.contract.quotes.update(
            quoteId: self.quoteId,
            XeroAccountingContracts2.Quotes.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts2.Quotes.Request.Update(quotes: quotes)
        )
    }
}
