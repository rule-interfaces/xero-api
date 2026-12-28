public import Coder
public import IETF_RFC_3339
public import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path.Reports {
    public struct ProfitAndLoss: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path.Reports {
    public var profitAndLoss: Xero.Accounting.Path.Reports.ProfitAndLoss { .init(contract: contract) }
}

extension Xero.Accounting.Path.Reports.ProfitAndLoss {
    public func get(
        fromDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        toDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        periods: Int64? = nil,
        timeframe: XeroAccountingContracts2.Reports.ProfitAndLoss.Request.GetQuery.Timeframe? = nil,
        trackingCategoryId: String? = nil,
        trackingCategoryId2: String? = nil,
        trackingOptionId: String? = nil,
        trackingOptionId2: String? = nil,
        standardLayout: Bool? = nil,
        paymentsOnly: Bool? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.ReportWithRows {
        try await self.contract.reports.profitAndLoss.get(
            XeroAccountingContracts2.Reports.ProfitAndLoss.Request.GetQuery(
                fromDate: fromDate,
                toDate: toDate,
                periods: periods,
                timeframe: timeframe,
                trackingCategoryId: trackingCategoryId,
                trackingCategoryId2: trackingCategoryId2,
                trackingOptionId: trackingOptionId,
                trackingOptionId2: trackingOptionId2,
                standardLayout: standardLayout,
                paymentsOnly: paymentsOnly
            )
        )
    }
}
