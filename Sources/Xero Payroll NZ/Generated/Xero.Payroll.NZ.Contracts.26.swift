public import HTTP
public import HTTP_Router_Interface
public import Interface

extension XeroPayrollNZContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var employees: XeroPayrollNZContracts.API.Employees { get }
            var deductions: XeroPayrollNZContracts.API.Deductions { get }
            var statutoryDeductions: XeroPayrollNZContracts.API.StatutoryDeductions { get }
            var superannuations: XeroPayrollNZContracts.API.Superannuations { get }
            var earningsRates: XeroPayrollNZContracts.API.EarningsRates { get }
            var leaveTypes: XeroPayrollNZContracts.API.LeaveTypes { get }
            var reimbursements: XeroPayrollNZContracts.API.Reimbursements { get }
            var timesheets: XeroPayrollNZContracts.API.Timesheets { get }
            var payRunCalendars: XeroPayrollNZContracts.API.PayRunCalendars { get }
            var payRuns: XeroPayrollNZContracts.API.PayRuns { get }
            var paySlips: XeroPayrollNZContracts.API.PaySlips { get }
            var settings: XeroPayrollNZContracts.API.Settings { get }
        }
    }
}

extension XeroPayrollNZContracts.API: HTTP.Interface {}
