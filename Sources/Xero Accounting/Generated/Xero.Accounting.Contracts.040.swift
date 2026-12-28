public import Coder
public import IETF_RFC_3339
import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path.Reports {
    public struct TrialBalance: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path.Reports {
    public var trialBalance: Xero.Accounting.Path.Reports.TrialBalance { .init(contract: contract) }
}

extension Xero.Accounting.Path.Reports.TrialBalance {
    public func get(date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil, paymentsOnly: Bool? = nil) async throws(Xero.Accounting.Failure) -> Xero.Accounting.ReportWithRows {
        try await self.contract.reports.trialBalance.get(XeroAccountingContracts2.Reports.TrialBalance.Request.GetQuery(date: date, paymentsOnly: paymentsOnly))
    }
}
