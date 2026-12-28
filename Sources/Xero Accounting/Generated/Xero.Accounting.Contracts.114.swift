public import Byte
public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path.PurchaseOrder {
    public struct Pdf: Sendable {
        package let contract: XeroAccountingContracts.API
        package let purchaseOrderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path.PurchaseOrder {
    public var pdf: Xero.Accounting.Path.PurchaseOrder.Pdf { .init(contract: contract, purchaseOrderId: purchaseOrderId) }
}

extension Xero.Accounting.Path.PurchaseOrder.Pdf {
    public func get() async throws(Xero.Accounting.Failure) -> [Byte] { try await self.contract.purchaseOrders.pdf.get(purchaseOrderId: self.purchaseOrderId) }
}
