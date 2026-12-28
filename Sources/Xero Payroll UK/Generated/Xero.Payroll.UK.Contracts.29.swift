public import HTTP
public import HTTP_Router_Interface
public import Interface

extension XeroPayrollUKContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var employees: XeroPayrollUKContracts.API.Employees { get }
            var statutoryLeaves: XeroPayrollUKContracts.API.StatutoryLeaves { get }
            var benefits: XeroPayrollUKContracts.API.Benefits { get }
            var deductions: XeroPayrollUKContracts.API.Deductions { get }
            var earningsOrders: XeroPayrollUKContracts.API.EarningsOrders { get }
            var earningsRates: XeroPayrollUKContracts.API.EarningsRates { get }
            var leaveTypes: XeroPayrollUKContracts.API.LeaveTypes { get }
            var reimbursements: XeroPayrollUKContracts.API.Reimbursements { get }
            var timesheets: XeroPayrollUKContracts.API.Timesheets { get }
            var payRunCalendars: XeroPayrollUKContracts.API.PayRunCalendars { get }
            var payRuns: XeroPayrollUKContracts.API.PayRuns { get }
            var payslips: XeroPayrollUKContracts.API.Payslips { get }
            var settings: XeroPayrollUKContracts.API.Settings { get }
        }
    }
}

extension XeroPayrollUKContracts.API: HTTP.Interface {}
