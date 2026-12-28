public import Coder
public import IETF_RFC_3339
public import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path.Reports {
    public struct BalanceSheet: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path.Reports {
    public var balanceSheet: Xero.Accounting.Path.Reports.BalanceSheet { .init(contract: contract) }
}

extension Xero.Accounting.Path.Reports.BalanceSheet {
    public func get(
        date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        periods: Int64? = nil,
        timeframe: XeroAccountingContracts2.Reports.BalanceSheet.Request.GetQuery.Timeframe? = nil,
        trackingOptionId1: String? = nil,
        trackingOptionId2: String? = nil,
        standardLayout: Bool? = nil,
        paymentsOnly: Bool? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.ReportWithRows {
        try await self.contract.reports.balanceSheet.get(
            XeroAccountingContracts2.Reports.BalanceSheet.Request.GetQuery(
                date: date,
                periods: periods,
                timeframe: timeframe,
                trackingOptionId1: trackingOptionId1,
                trackingOptionId2: trackingOptionId2,
                standardLayout: standardLayout,
                paymentsOnly: paymentsOnly
            )
        )
    }
}
