public import Xero_Finance_Types

extension Xero.Finance.Path {
    public struct BankStatementsPlus: Sendable {
        package let contract: XeroFinanceContracts.API
    }
}

extension Xero.Finance.Path {
    public var bankStatementsPlus: Xero.Finance.Path.BankStatementsPlus { .init(contract: contract) }
}
