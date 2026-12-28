public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct Prepayment: Sendable {
        package let contract: XeroAccountingContracts.API
        package let prepaymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path {
    public func prepayment(_ prepaymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Accounting.Path.Prepayment { .init(contract: contract, prepaymentId: prepaymentId) }
}

extension Xero.Accounting.Path.Prepayment {
    public func get() async throws(Xero.Accounting.Failure) -> Xero.Accounting.Prepayments { try await self.contract.prepayments.get(prepaymentId: self.prepaymentId) }
}
