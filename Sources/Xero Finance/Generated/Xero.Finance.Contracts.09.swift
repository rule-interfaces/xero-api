public import HTTP
public import HTTP_Router_Interface
public import Interface

extension XeroFinanceContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FinancialStatements: FinancialStatements.Interface, Sendable {
        public protocol Interface {
            var balanceSheet: XeroFinanceContracts.API.FinancialStatements.BalanceSheet { get }
            var cashflow: XeroFinanceContracts.API.FinancialStatements.Cashflow { get }
            var profitAndLoss: XeroFinanceContracts.API.FinancialStatements.ProfitAndLoss { get }
            var trialBalance: XeroFinanceContracts.API.FinancialStatements.TrialBalance { get }
            var contacts: XeroFinanceContracts.API.FinancialStatements.Contacts { get }
        }
    }
}

extension XeroFinanceContracts.API.FinancialStatements: HTTP.Interface {}
