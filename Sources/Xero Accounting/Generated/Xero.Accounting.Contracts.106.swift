public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path.Overpayment {
    public struct Allocation: Sendable {
        package let contract: XeroAccountingContracts.API
        package let overpaymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let allocationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path.Overpayment {
    public func allocation(_ allocationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Accounting.Path.Overpayment.Allocation {
        .init(contract: contract, overpaymentId: overpaymentId, allocationId: allocationId)
    }
}

extension Xero.Accounting.Path.Overpayment.Allocation {
    public func delete() async throws(Xero.Accounting.Failure) -> Xero.Accounting.Allocation {
        try await self.contract.overpayments.allocations.delete(overpaymentId: self.overpaymentId, allocationId: self.allocationId)
    }
}
