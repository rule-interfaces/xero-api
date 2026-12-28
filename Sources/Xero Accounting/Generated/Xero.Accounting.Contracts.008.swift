public import Coder
public import IETF_RFC_3339
import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct Budgets: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path {
    public var budgets: Xero.Accounting.Path.Budgets { .init(contract: contract) }
}

extension Xero.Accounting.Path.Budgets {
    public func list(
        ids: String? = nil,
        dateTo: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        dateFrom: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Budgets {
        try await self.contract.budgets.list(XeroAccountingContracts1.Budgets.Request.ListQuery(ids: ids, dateTo: dateTo, dateFrom: dateFrom))
    }
}
