public import Xero_Finance_Types

extension Xero.Finance.Path.FinancialStatements {
    public struct ProfitAndLoss: Sendable {
        package let contract: XeroFinanceContracts.API
    }
}

extension Xero.Finance.Path.FinancialStatements {
    public var profitAndLoss: Xero.Finance.Path.FinancialStatements.ProfitAndLoss { .init(contract: contract) }
}

extension Xero.Finance.Path.FinancialStatements.ProfitAndLoss {
    public func get(startDate: String? = nil, endDate: String? = nil) async throws(Xero.Finance.Failure) -> Xero.Finance.ProfitAndLossResponse {
        try await self.contract.financialStatements.profitAndLoss.get(XeroFinanceContracts.API.FinancialStatements.ProfitAndLoss.Request.GetQuery(startDate: startDate, endDate: endDate))
    }
}
