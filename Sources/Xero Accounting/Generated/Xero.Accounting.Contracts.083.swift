public import Coder
public import IETF_RFC_9562
public import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path.ExpenseClaim {
    public struct History: Sendable {
        package let contract: XeroAccountingContracts.API
        package let expenseClaimId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path.ExpenseClaim {
    public var history: Xero.Accounting.Path.ExpenseClaim.History { .init(contract: contract, expenseClaimId: expenseClaimId) }
}

extension Xero.Accounting.Path.ExpenseClaim.History {
    public func list() async throws(Xero.Accounting.Failure) -> Xero.Accounting.HistoryRecords { try await self.contract.expenseClaims.history.list(expenseClaimId: self.expenseClaimId) }

    public func create(
        _ headers: XeroAccountingContracts1.ExpenseClaims.History.Request.CreateHeaders,
        _ request: XeroAccountingContracts1.ExpenseClaims.History.Request.Create
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.HistoryRecords {
        try await self.contract.expenseClaims.history.create(expenseClaimId: self.expenseClaimId, headers, request)
    }
}
