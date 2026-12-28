public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct Overpayment: Sendable {
        package let contract: XeroAccountingContracts.API
        package let overpaymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path {
    public func overpayment(_ overpaymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Accounting.Path.Overpayment { .init(contract: contract, overpaymentId: overpaymentId) }
}

extension Xero.Accounting.Path.Overpayment {
    public func get() async throws(Xero.Accounting.Failure) -> Xero.Accounting.Overpayments { try await self.contract.overpayments.get(overpaymentId: self.overpaymentId) }
}
