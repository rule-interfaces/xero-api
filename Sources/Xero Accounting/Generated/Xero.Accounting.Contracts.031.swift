import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct Reports: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path {
    public var reports: Xero.Accounting.Path.Reports { .init(contract: contract) }
}

extension Xero.Accounting.Path.Reports {
    public func list() async throws(Xero.Accounting.Failure) -> Xero.Accounting.ReportWithRows { try await self.contract.reports.list() }
}
