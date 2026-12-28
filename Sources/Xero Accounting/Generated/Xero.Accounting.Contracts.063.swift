public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct Budget: Sendable {
        package let contract: XeroAccountingContracts.API
        package let budgetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path {
    public func budget(_ budgetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Accounting.Path.Budget { .init(contract: contract, budgetId: budgetId) }
}

extension Xero.Accounting.Path.Budget {
    public func get(
        dateTo: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        dateFrom: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Budgets {
        try await self.contract.budgets.get(budgetId: self.budgetId, XeroAccountingContracts1.Budgets.Request.GetQuery(dateTo: dateTo, dateFrom: dateFrom))
    }
}
