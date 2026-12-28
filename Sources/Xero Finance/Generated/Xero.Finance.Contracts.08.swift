public import HTTP
public import HTTP_Router_Interface
public import Interface

extension XeroFinanceContracts.API.FinancialStatements {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Contacts: Contacts.Interface, Sendable {
        public protocol Interface {
            var revenue: XeroFinanceContracts.API.FinancialStatements.Contacts.Revenue { get }
            var expense: XeroFinanceContracts.API.FinancialStatements.Contacts.Expense { get }
        }
    }
}

extension XeroFinanceContracts.API.FinancialStatements.Contacts: HTTP.Interface {}
