public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path.Prepayment {
    public struct Allocation: Sendable {
        package let contract: XeroAccountingContracts.API
        package let prepaymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let allocationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path.Prepayment {
    public func allocation(_ allocationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Accounting.Path.Prepayment.Allocation {
        .init(contract: contract, prepaymentId: prepaymentId, allocationId: allocationId)
    }
}

extension Xero.Accounting.Path.Prepayment.Allocation {
    public func delete() async throws(Xero.Accounting.Failure) -> Xero.Accounting.Allocation {
        try await self.contract.prepayments.allocations.delete(prepaymentId: self.prepaymentId, allocationId: self.allocationId)
    }
}
