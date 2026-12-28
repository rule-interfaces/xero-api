public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path.Receipt {
    public struct Attachments: Sendable {
        package let contract: XeroAccountingContracts.API
        package let receiptId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path.Receipt {
    public var attachments: Xero.Accounting.Path.Receipt.Attachments { .init(contract: contract, receiptId: receiptId) }
}

extension Xero.Accounting.Path.Receipt.Attachments {
    public func list() async throws(Xero.Accounting.Failure) -> Xero.Accounting.Attachments { try await self.contract.receipts.attachments.list(receiptId: self.receiptId) }
}
