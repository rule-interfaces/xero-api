public import Xero_Finance_Types

extension Xero.Finance.Path.FinancialStatements {
    public struct Contacts: Sendable {
        package let contract: XeroFinanceContracts.API
    }
}

extension Xero.Finance.Path.FinancialStatements {
    public var contacts: Xero.Finance.Path.FinancialStatements.Contacts { .init(contract: contract) }
}
