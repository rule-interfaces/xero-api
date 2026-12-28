import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path.Reports {
    public struct TenNinetyNine: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path.Reports {
    public var tenNinetyNine: Xero.Accounting.Path.Reports.TenNinetyNine { .init(contract: contract) }
}

extension Xero.Accounting.Path.Reports.TenNinetyNine {
    public func get(reportYear: String? = nil) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Reports {
        try await self.contract.reports.tenNinetyNine.get(XeroAccountingContracts2.Reports.TenNinetyNine.Request.GetQuery(reportYear: reportYear))
    }
}
