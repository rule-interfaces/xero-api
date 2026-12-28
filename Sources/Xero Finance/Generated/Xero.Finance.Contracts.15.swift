public import Xero_Finance_Types

extension Xero.Finance.Path {
    public struct FinancialStatements: Sendable {
        package let contract: XeroFinanceContracts.API
    }
}

extension Xero.Finance.Path {
    public var financialStatements: Xero.Finance.Path.FinancialStatements { .init(contract: contract) }
}
