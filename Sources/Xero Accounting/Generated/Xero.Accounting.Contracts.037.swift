public import Coder
public import IETF_RFC_3339
import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path.Reports {
    public struct BudgetSummary: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path.Reports {
    public var budgetSummary: Xero.Accounting.Path.Reports.BudgetSummary { .init(contract: contract) }
}

extension Xero.Accounting.Path.Reports.BudgetSummary {
    public func get(date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil, periods: Int64? = nil, timeframe: Int64? = nil) async throws(Xero.Accounting.Failure) -> Xero.Accounting.ReportWithRows {
        try await self.contract.reports.budgetSummary.get(XeroAccountingContracts2.Reports.BudgetSummary.Request.GetQuery(date: date, periods: periods, timeframe: timeframe))
    }
}
