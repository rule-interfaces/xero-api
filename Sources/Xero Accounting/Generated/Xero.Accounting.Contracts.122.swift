public import Byte
public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path.Quote {
    public struct Pdf: Sendable {
        package let contract: XeroAccountingContracts.API
        package let quoteId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path.Quote {
    public var pdf: Xero.Accounting.Path.Quote.Pdf { .init(contract: contract, quoteId: quoteId) }
}

extension Xero.Accounting.Path.Quote.Pdf {
    public func get() async throws(Xero.Accounting.Failure) -> [Byte] { try await self.contract.quotes.pdf.get(quoteId: self.quoteId) }
}
