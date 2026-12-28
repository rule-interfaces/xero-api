#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Xero_Payroll_UK

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("XeroPayrollUKContracts.API.Employees.Tax.Get.route", expected: 3) { Benchmark.consume(XeroPayrollUKContracts.API.Employees.Tax.Get.route) }
            Self.record("XeroPayrollUKContracts.API.Employees.Ukopeningbalances.Get.route", expected: 3) { Benchmark.consume(XeroPayrollUKContracts.API.Employees.Ukopeningbalances.Get.route) }
            Self.record("XeroPayrollUKContracts.API.Employees.Ukopeningbalances.Create.route", expected: 3) { Benchmark.consume(XeroPayrollUKContracts.API.Employees.Ukopeningbalances.Create.route) }
            Self.record("XeroPayrollUKContracts.API.Employees.Ukopeningbalances.Update.route", expected: 3) { Benchmark.consume(XeroPayrollUKContracts.API.Employees.Ukopeningbalances.Update.route) }
            Self.record("XeroPayrollUKContracts.API.Employees.Leave.List.route", expected: 3) { Benchmark.consume(XeroPayrollUKContracts.API.Employees.Leave.List.route) }
            Self.record("XeroPayrollUKContracts.API.Employees.Leave.Create.route", expected: 3) { Benchmark.consume(XeroPayrollUKContracts.API.Employees.Leave.Create.route) }
            Self.record("XeroPayrollUKContracts.API.Employees.Leave.Get.route", expected: 3) { Benchmark.consume(XeroPayrollUKContracts.API.Employees.Leave.Get.route) }
            Self.record("XeroPayrollUKContracts.API.Employees.Leave.Update.route", expected: 3) { Benchmark.consume(XeroPayrollUKContracts.API.Employees.Leave.Update.route) }
            Self.record("XeroPayrollUKContracts.API.Employees.Leave.Delete.route", expected: 3) { Benchmark.consume(XeroPayrollUKContracts.API.Employees.Leave.Delete.route) }
            Self.record("XeroPayrollUKContracts.API.Employees.LeaveBalances.List.route", expected: 3) { Benchmark.consume(XeroPayrollUKContracts.API.Employees.LeaveBalances.List.route) }
            Self.record("XeroPayrollUKContracts.API.Employees.StatutoryLeaveBalance.Get.route", expected: 3) {
                Benchmark.consume(XeroPayrollUKContracts.API.Employees.StatutoryLeaveBalance.Get.route)
            }
            Self.record("XeroPayrollUKContracts.API.Employees.LeavePeriods.List.route", expected: 3) { Benchmark.consume(XeroPayrollUKContracts.API.Employees.LeavePeriods.List.route) }
            Self.record("XeroPayrollUKContracts.API.Employees.LeaveTypes.List.route", expected: 3) { Benchmark.consume(XeroPayrollUKContracts.API.Employees.LeaveTypes.List.route) }
            Self.record("XeroPayrollUKContracts.API.Employees.LeaveTypes.Create.route", expected: 3) { Benchmark.consume(XeroPayrollUKContracts.API.Employees.LeaveTypes.Create.route) }
            Self.record("XeroPayrollUKContracts.API.Employees.PaymentMethods.Get.route", expected: 3) { Benchmark.consume(XeroPayrollUKContracts.API.Employees.PaymentMethods.Get.route) }
            Self.record("XeroPayrollUKContracts.API.Employees.PaymentMethods.Create.route", expected: 3) { Benchmark.consume(XeroPayrollUKContracts.API.Employees.PaymentMethods.Create.route) }
            Self.record("XeroPayrollUKContracts.API.Employees.PayTemplates.Earnings.Create.route", expected: 3) {
                Benchmark.consume(XeroPayrollUKContracts.API.Employees.PayTemplates.Earnings.Create.route)
            }
            Self.record("XeroPayrollUKContracts.API.Employees.PayTemplates.Earnings.Update.route", expected: 3) {
                Benchmark.consume(XeroPayrollUKContracts.API.Employees.PayTemplates.Earnings.Update.route)
            }
            Self.record("XeroPayrollUKContracts.API.Employees.PayTemplates.Earnings.Delete.route", expected: 3) {
                Benchmark.consume(XeroPayrollUKContracts.API.Employees.PayTemplates.Earnings.Delete.route)
            }
            Self.record("XeroPayrollUKContracts.API.Employees.PayTemplates.Get.route", expected: 3) { Benchmark.consume(XeroPayrollUKContracts.API.Employees.PayTemplates.Get.route) }
            Self.record("XeroPayrollUKContracts.API.Employees.SalaryAndWages.List.route", expected: 3) { Benchmark.consume(XeroPayrollUKContracts.API.Employees.SalaryAndWages.List.route) }
            Self.record("XeroPayrollUKContracts.API.Employees.SalaryAndWages.Create.route", expected: 3) { Benchmark.consume(XeroPayrollUKContracts.API.Employees.SalaryAndWages.Create.route) }
            Self.record("XeroPayrollUKContracts.API.Employees.SalaryAndWages.Get.route", expected: 3) { Benchmark.consume(XeroPayrollUKContracts.API.Employees.SalaryAndWages.Get.route) }
            Self.record("XeroPayrollUKContracts.API.Employees.SalaryAndWages.Update.route", expected: 3) { Benchmark.consume(XeroPayrollUKContracts.API.Employees.SalaryAndWages.Update.route) }
            Self.record("XeroPayrollUKContracts.API.Employees.SalaryAndWages.Delete.route", expected: 3) { Benchmark.consume(XeroPayrollUKContracts.API.Employees.SalaryAndWages.Delete.route) }
            Self.record("XeroPayrollUKContracts.API.Employees.List.route", expected: 2) { Benchmark.consume(XeroPayrollUKContracts.API.Employees.List.route) }
            Self.record("XeroPayrollUKContracts.API.Employees.Create.route", expected: 2) { Benchmark.consume(XeroPayrollUKContracts.API.Employees.Create.route) }
            Self.record("XeroPayrollUKContracts.API.Employees.Get.route", expected: 2) { Benchmark.consume(XeroPayrollUKContracts.API.Employees.Get.route) }
            Self.record("XeroPayrollUKContracts.API.Employees.Update.route", expected: 2) { Benchmark.consume(XeroPayrollUKContracts.API.Employees.Update.route) }
            Self.record("XeroPayrollUKContracts.API.Employees.Employment.route", expected: 3) { Benchmark.consume(XeroPayrollUKContracts.API.Employees.Employment.route) }
            Self.record("XeroPayrollUKContracts.API.Employees.Paytemplateearnings.route", expected: 3) { Benchmark.consume(XeroPayrollUKContracts.API.Employees.Paytemplateearnings.route) }
            Self.record("XeroPayrollUKContracts.API.StatutoryLeaves.Summary.List.route", expected: 2) { Benchmark.consume(XeroPayrollUKContracts.API.StatutoryLeaves.Summary.List.route) }
            Self.record("XeroPayrollUKContracts.API.StatutoryLeaves.Sick.Create.route", expected: 2) { Benchmark.consume(XeroPayrollUKContracts.API.StatutoryLeaves.Sick.Create.route) }
            Self.record("XeroPayrollUKContracts.API.StatutoryLeaves.Sick.Get.route", expected: 2) { Benchmark.consume(XeroPayrollUKContracts.API.StatutoryLeaves.Sick.Get.route) }
            Self.record("XeroPayrollUKContracts.API.Benefits.List.route", expected: 2) { Benchmark.consume(XeroPayrollUKContracts.API.Benefits.List.route) }
            Self.record("XeroPayrollUKContracts.API.Benefits.Create.route", expected: 2) { Benchmark.consume(XeroPayrollUKContracts.API.Benefits.Create.route) }
            Self.record("XeroPayrollUKContracts.API.Benefits.Get.route", expected: 2) { Benchmark.consume(XeroPayrollUKContracts.API.Benefits.Get.route) }
            Self.record("XeroPayrollUKContracts.API.Deductions.List.route", expected: 2) { Benchmark.consume(XeroPayrollUKContracts.API.Deductions.List.route) }
            Self.record("XeroPayrollUKContracts.API.Deductions.Create.route", expected: 2) { Benchmark.consume(XeroPayrollUKContracts.API.Deductions.Create.route) }
            Self.record("XeroPayrollUKContracts.API.Deductions.Get.route", expected: 2) { Benchmark.consume(XeroPayrollUKContracts.API.Deductions.Get.route) }
            Self.record("XeroPayrollUKContracts.API.EarningsOrders.List.route", expected: 2) { Benchmark.consume(XeroPayrollUKContracts.API.EarningsOrders.List.route) }
            Self.record("XeroPayrollUKContracts.API.EarningsOrders.Get.route", expected: 2) { Benchmark.consume(XeroPayrollUKContracts.API.EarningsOrders.Get.route) }
            Self.record("XeroPayrollUKContracts.API.EarningsRates.List.route", expected: 2) { Benchmark.consume(XeroPayrollUKContracts.API.EarningsRates.List.route) }
            Self.record("XeroPayrollUKContracts.API.EarningsRates.Create.route", expected: 2) { Benchmark.consume(XeroPayrollUKContracts.API.EarningsRates.Create.route) }
            Self.record("XeroPayrollUKContracts.API.EarningsRates.Get.route", expected: 2) { Benchmark.consume(XeroPayrollUKContracts.API.EarningsRates.Get.route) }
            Self.record("XeroPayrollUKContracts.API.LeaveTypes.List.route", expected: 2) { Benchmark.consume(XeroPayrollUKContracts.API.LeaveTypes.List.route) }
            Self.record("XeroPayrollUKContracts.API.LeaveTypes.Create.route", expected: 2) { Benchmark.consume(XeroPayrollUKContracts.API.LeaveTypes.Create.route) }
            Self.record("XeroPayrollUKContracts.API.LeaveTypes.Get.route", expected: 2) { Benchmark.consume(XeroPayrollUKContracts.API.LeaveTypes.Get.route) }
            Self.record("XeroPayrollUKContracts.API.Reimbursements.List.route", expected: 2) { Benchmark.consume(XeroPayrollUKContracts.API.Reimbursements.List.route) }
            Self.record("XeroPayrollUKContracts.API.Reimbursements.Create.route", expected: 2) { Benchmark.consume(XeroPayrollUKContracts.API.Reimbursements.Create.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("XeroPayrollUKContracts.API.Reimbursements.Get.route", expected: 2) { Benchmark.consume(XeroPayrollUKContracts.API.Reimbursements.Get.route) }
            Self.record("XeroPayrollUKContracts.API.Timesheets.Lines.Create.route", expected: 3) { Benchmark.consume(XeroPayrollUKContracts.API.Timesheets.Lines.Create.route) }
            Self.record("XeroPayrollUKContracts.API.Timesheets.Lines.Update.route", expected: 3) { Benchmark.consume(XeroPayrollUKContracts.API.Timesheets.Lines.Update.route) }
            Self.record("XeroPayrollUKContracts.API.Timesheets.Lines.Delete.route", expected: 3) { Benchmark.consume(XeroPayrollUKContracts.API.Timesheets.Lines.Delete.route) }
            Self.record("XeroPayrollUKContracts.API.Timesheets.List.route", expected: 2) { Benchmark.consume(XeroPayrollUKContracts.API.Timesheets.List.route) }
            Self.record("XeroPayrollUKContracts.API.Timesheets.Create.route", expected: 2) { Benchmark.consume(XeroPayrollUKContracts.API.Timesheets.Create.route) }
            Self.record("XeroPayrollUKContracts.API.Timesheets.Get.route", expected: 2) { Benchmark.consume(XeroPayrollUKContracts.API.Timesheets.Get.route) }
            Self.record("XeroPayrollUKContracts.API.Timesheets.Delete.route", expected: 2) { Benchmark.consume(XeroPayrollUKContracts.API.Timesheets.Delete.route) }
            Self.record("XeroPayrollUKContracts.API.Timesheets.Approve.route", expected: 3) { Benchmark.consume(XeroPayrollUKContracts.API.Timesheets.Approve.route) }
            Self.record("XeroPayrollUKContracts.API.Timesheets.RevertToDraft.route", expected: 3) { Benchmark.consume(XeroPayrollUKContracts.API.Timesheets.RevertToDraft.route) }
            Self.record("XeroPayrollUKContracts.API.PayRunCalendars.List.route", expected: 2) { Benchmark.consume(XeroPayrollUKContracts.API.PayRunCalendars.List.route) }
            Self.record("XeroPayrollUKContracts.API.PayRunCalendars.Create.route", expected: 2) { Benchmark.consume(XeroPayrollUKContracts.API.PayRunCalendars.Create.route) }
            Self.record("XeroPayrollUKContracts.API.PayRunCalendars.Get.route", expected: 2) { Benchmark.consume(XeroPayrollUKContracts.API.PayRunCalendars.Get.route) }
            Self.record("XeroPayrollUKContracts.API.PayRuns.List.route", expected: 2) { Benchmark.consume(XeroPayrollUKContracts.API.PayRuns.List.route) }
            Self.record("XeroPayrollUKContracts.API.PayRuns.Get.route", expected: 2) { Benchmark.consume(XeroPayrollUKContracts.API.PayRuns.Get.route) }
            Self.record("XeroPayrollUKContracts.API.Payslips.List.route", expected: 2) { Benchmark.consume(XeroPayrollUKContracts.API.Payslips.List.route) }
            Self.record("XeroPayrollUKContracts.API.Payslips.Get.route", expected: 2) { Benchmark.consume(XeroPayrollUKContracts.API.Payslips.Get.route) }
            Self.record("XeroPayrollUKContracts.API.Settings.TrackingCategories.Get.route", expected: 3) { Benchmark.consume(XeroPayrollUKContracts.API.Settings.TrackingCategories.Get.route) }
            Self.record("XeroPayrollUKContracts.API.Settings.Get.route", expected: 2) { Benchmark.consume(XeroPayrollUKContracts.API.Settings.Get.route) }
        }
    }
#endif
