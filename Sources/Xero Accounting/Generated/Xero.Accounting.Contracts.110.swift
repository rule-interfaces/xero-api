public import Coder
public import IETF_RFC_9562
public import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path.Prepayment {
    public struct Allocations: Sendable {
        package let contract: XeroAccountingContracts.API
        package let prepaymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path.Prepayment {
    public var allocations: Xero.Accounting.Path.Prepayment.Allocations { .init(contract: contract, prepaymentId: prepaymentId) }
}

extension Xero.Accounting.Path.Prepayment.Allocations {
    public func create(
        _ query: XeroAccountingContracts2.Prepayments.Allocations.Request.CreateQuery,
        _ headers: XeroAccountingContracts2.Prepayments.Allocations.Request.CreateHeaders,
        _ request: XeroAccountingContracts2.Prepayments.Allocations.Request.Create
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Allocations {
        try await self.contract.prepayments.allocations.create(prepaymentId: self.prepaymentId, query, headers, request)
    }
}
