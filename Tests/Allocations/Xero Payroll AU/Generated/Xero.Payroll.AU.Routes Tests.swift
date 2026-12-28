#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Xero_Payroll_AU

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("XeroPayrollAUContracts.API.Employees.List.route", expected: 2) { Benchmark.consume(XeroPayrollAUContracts.API.Employees.List.route) }
            Self.record("XeroPayrollAUContracts.API.Employees.Create.route", expected: 2) { Benchmark.consume(XeroPayrollAUContracts.API.Employees.Create.route) }
            Self.record("XeroPayrollAUContracts.API.Employees.Get.route", expected: 2) { Benchmark.consume(XeroPayrollAUContracts.API.Employees.Get.route) }
            Self.record("XeroPayrollAUContracts.API.Employees.Update.route", expected: 2) { Benchmark.consume(XeroPayrollAUContracts.API.Employees.Update.route) }
            Self.record("XeroPayrollAUContracts.API.LeaveApplications.V2.List.route", expected: 3) { Benchmark.consume(XeroPayrollAUContracts.API.LeaveApplications.V2.List.route) }
            Self.record("XeroPayrollAUContracts.API.LeaveApplications.List.route", expected: 3) { Benchmark.consume(XeroPayrollAUContracts.API.LeaveApplications.List.route) }
            Self.record("XeroPayrollAUContracts.API.LeaveApplications.Create.route", expected: 3) { Benchmark.consume(XeroPayrollAUContracts.API.LeaveApplications.Create.route) }
            Self.record("XeroPayrollAUContracts.API.LeaveApplications.Get.route", expected: 4) { Benchmark.consume(XeroPayrollAUContracts.API.LeaveApplications.Get.route) }
            Self.record("XeroPayrollAUContracts.API.LeaveApplications.Update.route", expected: 3) { Benchmark.consume(XeroPayrollAUContracts.API.LeaveApplications.Update.route) }
            Self.record("XeroPayrollAUContracts.API.LeaveApplications.Approve.route", expected: 4) { Benchmark.consume(XeroPayrollAUContracts.API.LeaveApplications.Approve.route) }
            Self.record("XeroPayrollAUContracts.API.LeaveApplications.Reject.route", expected: 4) { Benchmark.consume(XeroPayrollAUContracts.API.LeaveApplications.Reject.route) }
            Self.record("XeroPayrollAUContracts.API.PayItems.Get.route", expected: 2) { Benchmark.consume(XeroPayrollAUContracts.API.PayItems.Get.route) }
            Self.record("XeroPayrollAUContracts.API.PayItems.Create.route", expected: 2) { Benchmark.consume(XeroPayrollAUContracts.API.PayItems.Create.route) }
            Self.record("XeroPayrollAUContracts.API.PayrollCalendars.List.route", expected: 3) { Benchmark.consume(XeroPayrollAUContracts.API.PayrollCalendars.List.route) }
            Self.record("XeroPayrollAUContracts.API.PayrollCalendars.Create.route", expected: 3) { Benchmark.consume(XeroPayrollAUContracts.API.PayrollCalendars.Create.route) }
            Self.record("XeroPayrollAUContracts.API.PayrollCalendars.Get.route", expected: 3) { Benchmark.consume(XeroPayrollAUContracts.API.PayrollCalendars.Get.route) }
            Self.record("XeroPayrollAUContracts.API.PayRuns.List.route", expected: 2) { Benchmark.consume(XeroPayrollAUContracts.API.PayRuns.List.route) }
            Self.record("XeroPayrollAUContracts.API.PayRuns.Create.route", expected: 2) { Benchmark.consume(XeroPayrollAUContracts.API.PayRuns.Create.route) }
            Self.record("XeroPayrollAUContracts.API.PayRuns.Get.route", expected: 2) { Benchmark.consume(XeroPayrollAUContracts.API.PayRuns.Get.route) }
            Self.record("XeroPayrollAUContracts.API.PayRuns.Update.route", expected: 2) { Benchmark.consume(XeroPayrollAUContracts.API.PayRuns.Update.route) }
            Self.record("XeroPayrollAUContracts.API.Payslip.Get.route", expected: 2) { Benchmark.consume(XeroPayrollAUContracts.API.Payslip.Get.route) }
            Self.record("XeroPayrollAUContracts.API.Payslip.Update.route", expected: 2) { Benchmark.consume(XeroPayrollAUContracts.API.Payslip.Update.route) }
            Self.record("XeroPayrollAUContracts.API.Settings.Get.route", expected: 2) { Benchmark.consume(XeroPayrollAUContracts.API.Settings.Get.route) }
            Self.record("XeroPayrollAUContracts.API.Superfunds.List.route", expected: 2) { Benchmark.consume(XeroPayrollAUContracts.API.Superfunds.List.route) }
            Self.record("XeroPayrollAUContracts.API.Superfunds.Create.route", expected: 2) { Benchmark.consume(XeroPayrollAUContracts.API.Superfunds.Create.route) }
            Self.record("XeroPayrollAUContracts.API.Superfunds.Get.route", expected: 2) { Benchmark.consume(XeroPayrollAUContracts.API.Superfunds.Get.route) }
            Self.record("XeroPayrollAUContracts.API.Superfunds.Update.route", expected: 2) { Benchmark.consume(XeroPayrollAUContracts.API.Superfunds.Update.route) }
            Self.record("XeroPayrollAUContracts.API.SuperfundProducts.List.route", expected: 3) { Benchmark.consume(XeroPayrollAUContracts.API.SuperfundProducts.List.route) }
            Self.record("XeroPayrollAUContracts.API.Timesheets.List.route", expected: 2) { Benchmark.consume(XeroPayrollAUContracts.API.Timesheets.List.route) }
            Self.record("XeroPayrollAUContracts.API.Timesheets.Create.route", expected: 2) { Benchmark.consume(XeroPayrollAUContracts.API.Timesheets.Create.route) }
            Self.record("XeroPayrollAUContracts.API.Timesheets.Get.route", expected: 2) { Benchmark.consume(XeroPayrollAUContracts.API.Timesheets.Get.route) }
            Self.record("XeroPayrollAUContracts.API.Timesheets.Update.route", expected: 2) { Benchmark.consume(XeroPayrollAUContracts.API.Timesheets.Update.route) }
        }
    }
#endif
