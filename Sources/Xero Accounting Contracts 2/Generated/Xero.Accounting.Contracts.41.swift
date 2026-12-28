public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Xero_Accounting_Types

extension XeroAccountingContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reports: Reports.Interface, Sendable {
        public protocol Interface {
            var tenNinetyNine: XeroAccountingContracts2.Reports.TenNinetyNine { get }
            var agedPayablesByContact: XeroAccountingContracts2.Reports.AgedPayablesByContact { get }
            var agedReceivablesByContact: XeroAccountingContracts2.Reports.AgedReceivablesByContact { get }
            var balanceSheet: XeroAccountingContracts2.Reports.BalanceSheet { get }
            var bankSummary: XeroAccountingContracts2.Reports.BankSummary { get }
            var budgetSummary: XeroAccountingContracts2.Reports.BudgetSummary { get }
            var executiveSummary: XeroAccountingContracts2.Reports.ExecutiveSummary { get }
            var profitAndLoss: XeroAccountingContracts2.Reports.ProfitAndLoss { get }
            var trialBalance: XeroAccountingContracts2.Reports.TrialBalance { get }
            func get(reportId: String) async throws(Xero.Accounting.Failure) -> Xero.Accounting.ReportWithRows
            func list() async throws(Xero.Accounting.Failure) -> Xero.Accounting.ReportWithRows
        }
    }
}

extension XeroAccountingContracts2.Reports: HTTP.Interface {}

extension XeroAccountingContracts2.Reports.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "api.xro/2.0/Reports/AgedPayablesByContact",
            "api.xro/2.0/Reports/AgedReceivablesByContact",
            "api.xro/2.0/Reports/BalanceSheet",
            "api.xro/2.0/Reports/BankSummary",
            "api.xro/2.0/Reports/BudgetSummary",
            "api.xro/2.0/Reports/ExecutiveSummary",
            "api.xro/2.0/Reports/ProfitAndLoss",
            "api.xro/2.0/Reports/TenNinetyNine",
            "api.xro/2.0/Reports/TrialBalance"
        )
        "api.xro/2.0/Reports"
        \.reportId
    }
}

extension XeroAccountingContracts2.Reports.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/Reports"
    }
}
