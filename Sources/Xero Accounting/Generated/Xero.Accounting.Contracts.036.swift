public import Coder
public import IETF_RFC_3339
import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path.Reports {
    public struct BankSummary: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path.Reports {
    public var bankSummary: Xero.Accounting.Path.Reports.BankSummary { .init(contract: contract) }
}

extension Xero.Accounting.Path.Reports.BankSummary {
    public func get(
        fromDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        toDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.ReportWithRows {
        try await self.contract.reports.bankSummary.get(XeroAccountingContracts2.Reports.BankSummary.Request.GetQuery(fromDate: fromDate, toDate: toDate))
    }
}
