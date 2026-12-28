import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct Report: Sendable {
        package let contract: XeroAccountingContracts.API
        package let reportId: String
    }
}

extension Xero.Accounting.Path {
    public func report(_ reportId: String) -> Xero.Accounting.Path.Report { .init(contract: contract, reportId: reportId) }
}

extension Xero.Accounting.Path.Report {
    public func get() async throws(Xero.Accounting.Failure) -> Xero.Accounting.ReportWithRows { try await self.contract.reports.get(reportId: self.reportId) }
}
