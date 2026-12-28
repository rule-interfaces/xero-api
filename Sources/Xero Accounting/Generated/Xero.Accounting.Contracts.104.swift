public import Coder
public import IETF_RFC_9562
public import Xero_Accounting_Contracts_2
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
        _ query: XeroAccountingContracts2.Overpayments.Allocations.Request.CreateQuery,
        _ headers: XeroAccountingContracts2.Overpayments.Allocations.Request.CreateHeaders,
        _ request: XeroAccountingContracts2.Overpayments.Allocations.Request.Create
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Allocations {
        try await self.contract.overpayments.allocations.create(overpaymentId: self.overpaymentId, query, headers, request)
    }
}
