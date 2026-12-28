public import Xero_Finance_Types

extension Xero.Finance.Path.FinancialStatements {
    public struct BalanceSheet: Sendable {
        package let contract: XeroFinanceContracts.API
    }
}

extension Xero.Finance.Path.FinancialStatements {
    public var balanceSheet: Xero.Finance.Path.FinancialStatements.BalanceSheet { .init(contract: contract) }
}

extension Xero.Finance.Path.FinancialStatements.BalanceSheet {
    public func get(balanceDate: String? = nil) async throws(Xero.Finance.Failure) -> Xero.Finance.BalanceSheetResponse {
        try await self.contract.financialStatements.balanceSheet.get(XeroFinanceContracts.API.FinancialStatements.BalanceSheet.Request.GetQuery(balanceDate: balanceDate))
    }
}
