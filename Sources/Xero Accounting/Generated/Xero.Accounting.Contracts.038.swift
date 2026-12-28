public import Coder
public import IETF_RFC_3339
import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path.Reports {
    public struct ExecutiveSummary: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path.Reports {
    public var executiveSummary: Xero.Accounting.Path.Reports.ExecutiveSummary { .init(contract: contract) }
}

extension Xero.Accounting.Path.Reports.ExecutiveSummary {
    public func get(date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil) async throws(Xero.Accounting.Failure) -> Xero.Accounting.ReportWithRows {
        try await self.contract.reports.executiveSummary.get(XeroAccountingContracts2.Reports.ExecutiveSummary.Request.GetQuery(date: date))
    }
}
