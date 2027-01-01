public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct ExpenseClaim: Sendable {
        package let contract: XeroAccountingContracts.API
        package let expenseClaimId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path {
    public func expenseClaim(_ expenseClaimId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Accounting.Path.ExpenseClaim { .init(contract: contract, expenseClaimId: expenseClaimId) }
}

extension Xero.Accounting.Path.ExpenseClaim {
    public func get() async throws(Xero.Accounting.Failure) -> Xero.Accounting.ExpenseClaims { try await self.contract.expenseClaims.get(expenseClaimId: self.expenseClaimId) }

    public func update(expenseClaims: [Xero.Accounting.ExpenseClaim]? = nil, idempotencyKey: String? = nil) async throws(Xero.Accounting.Failure) -> Xero.Accounting.ExpenseClaims {
        try await self.contract.expenseClaims.update(
            expenseClaimId: self.expenseClaimId,
            XeroAccountingContracts1.ExpenseClaims.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts1.ExpenseClaims.Request.Update(expenseClaims: expenseClaims)
        )
    }
}
