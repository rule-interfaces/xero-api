public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path.Overpayment {
    public struct Allocations: Sendable {
        package let contract: XeroAccountingContracts.API
        package let overpaymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path.Overpayment {
    public var allocations: Xero.Accounting.Path.Overpayment.Allocations { .init(contract: contract, overpaymentId: overpaymentId) }
}

extension Xero.Accounting.Path.Overpayment.Allocations {
    public func create(
        summarizeErrors: Bool? = nil,
        allocations: [Xero.Accounting.Allocation]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Allocations {
        try await self.contract.overpayments.allocations.create(
            overpaymentId: self.overpaymentId,
            XeroAccountingContracts2.Overpayments.Allocations.Request.CreateQuery(summarizeErrors: summarizeErrors),
            XeroAccountingContracts2.Overpayments.Allocations.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts2.Overpayments.Allocations.Request.Create(allocations: allocations)
        )
    }
}
