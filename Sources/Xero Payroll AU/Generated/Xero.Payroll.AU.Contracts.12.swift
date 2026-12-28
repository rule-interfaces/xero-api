public import HTTP
public import HTTP_Router_Interface
public import Interface

extension XeroPayrollAUContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var employees: XeroPayrollAUContracts.API.Employees { get }
            var leaveApplications: XeroPayrollAUContracts.API.LeaveApplications { get }
            var payItems: XeroPayrollAUContracts.API.PayItems { get }
            var payrollCalendars: XeroPayrollAUContracts.API.PayrollCalendars { get }
            var payRuns: XeroPayrollAUContracts.API.PayRuns { get }
            var payslip: XeroPayrollAUContracts.API.Payslip { get }
            var settings: XeroPayrollAUContracts.API.Settings { get }
            var superfunds: XeroPayrollAUContracts.API.Superfunds { get }
            var superfundProducts: XeroPayrollAUContracts.API.SuperfundProducts { get }
            var timesheets: XeroPayrollAUContracts.API.Timesheets { get }
        }
    }
}

extension XeroPayrollAUContracts.API: HTTP.Interface {}
