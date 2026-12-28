#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Xero_Payroll_NZ

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("XeroPayrollNZContracts.API.Employees.Tax.Get.route", expected: 3) { Benchmark.consume(XeroPayrollNZContracts.API.Employees.Tax.Get.route) }
            Self.record("XeroPayrollNZContracts.API.Employees.Tax.Update.route", expected: 3) { Benchmark.consume(XeroPayrollNZContracts.API.Employees.Tax.Update.route) }
            Self.record("XeroPayrollNZContracts.API.Employees.OpeningBalances.List.route", expected: 3) { Benchmark.consume(XeroPayrollNZContracts.API.Employees.OpeningBalances.List.route) }
            Self.record("XeroPayrollNZContracts.API.Employees.OpeningBalances.Create.route", expected: 3) { Benchmark.consume(XeroPayrollNZContracts.API.Employees.OpeningBalances.Create.route) }
            Self.record("XeroPayrollNZContracts.API.Employees.Leave.List.route", expected: 3) { Benchmark.consume(XeroPayrollNZContracts.API.Employees.Leave.List.route) }
            Self.record("XeroPayrollNZContracts.API.Employees.Leave.Create.route", expected: 3) { Benchmark.consume(XeroPayrollNZContracts.API.Employees.Leave.Create.route) }
            Self.record("XeroPayrollNZContracts.API.Employees.Leave.Update.route", expected: 3) { Benchmark.consume(XeroPayrollNZContracts.API.Employees.Leave.Update.route) }
            Self.record("XeroPayrollNZContracts.API.Employees.Leave.Delete.route", expected: 3) { Benchmark.consume(XeroPayrollNZContracts.API.Employees.Leave.Delete.route) }
            Self.record("XeroPayrollNZContracts.API.Employees.LeaveBalances.List.route", expected: 3) { Benchmark.consume(XeroPayrollNZContracts.API.Employees.LeaveBalances.List.route) }
            Self.record("XeroPayrollNZContracts.API.Employees.LeavePeriods.List.route", expected: 3) { Benchmark.consume(XeroPayrollNZContracts.API.Employees.LeavePeriods.List.route) }
            Self.record("XeroPayrollNZContracts.API.Employees.LeaveTypes.List.route", expected: 3) { Benchmark.consume(XeroPayrollNZContracts.API.Employees.LeaveTypes.List.route) }
            Self.record("XeroPayrollNZContracts.API.Employees.LeaveTypes.Create.route", expected: 3) { Benchmark.consume(XeroPayrollNZContracts.API.Employees.LeaveTypes.Create.route) }
            Self.record("XeroPayrollNZContracts.API.Employees.PaymentMethods.Get.route", expected: 3) { Benchmark.consume(XeroPayrollNZContracts.API.Employees.PaymentMethods.Get.route) }
            Self.record("XeroPayrollNZContracts.API.Employees.PaymentMethods.Create.route", expected: 3) { Benchmark.consume(XeroPayrollNZContracts.API.Employees.PaymentMethods.Create.route) }
            Self.record("XeroPayrollNZContracts.API.Employees.PayTemplates.Earnings.Create.route", expected: 3) {
                Benchmark.consume(XeroPayrollNZContracts.API.Employees.PayTemplates.Earnings.Create.route)
            }
            Self.record("XeroPayrollNZContracts.API.Employees.PayTemplates.Earnings.Update.route", expected: 3) {
                Benchmark.consume(XeroPayrollNZContracts.API.Employees.PayTemplates.Earnings.Update.route)
            }
            Self.record("XeroPayrollNZContracts.API.Employees.PayTemplates.Earnings.Delete.route", expected: 3) {
                Benchmark.consume(XeroPayrollNZContracts.API.Employees.PayTemplates.Earnings.Delete.route)
            }
            Self.record("XeroPayrollNZContracts.API.Employees.PayTemplates.Get.route", expected: 3) { Benchmark.consume(XeroPayrollNZContracts.API.Employees.PayTemplates.Get.route) }
            Self.record("XeroPayrollNZContracts.API.Employees.SalaryAndWages.List.route", expected: 3) { Benchmark.consume(XeroPayrollNZContracts.API.Employees.SalaryAndWages.List.route) }
            Self.record("XeroPayrollNZContracts.API.Employees.SalaryAndWages.Create.route", expected: 3) { Benchmark.consume(XeroPayrollNZContracts.API.Employees.SalaryAndWages.Create.route) }
            Self.record("XeroPayrollNZContracts.API.Employees.SalaryAndWages.Get.route", expected: 3) { Benchmark.consume(XeroPayrollNZContracts.API.Employees.SalaryAndWages.Get.route) }
            Self.record("XeroPayrollNZContracts.API.Employees.SalaryAndWages.Update.route", expected: 3) { Benchmark.consume(XeroPayrollNZContracts.API.Employees.SalaryAndWages.Update.route) }
            Self.record("XeroPayrollNZContracts.API.Employees.SalaryAndWages.Delete.route", expected: 3) { Benchmark.consume(XeroPayrollNZContracts.API.Employees.SalaryAndWages.Delete.route) }
            Self.record("XeroPayrollNZContracts.API.Employees.WorkingPatterns.List.route", expected: 3) { Benchmark.consume(XeroPayrollNZContracts.API.Employees.WorkingPatterns.List.route) }
            Self.record("XeroPayrollNZContracts.API.Employees.WorkingPatterns.Create.route", expected: 3) { Benchmark.consume(XeroPayrollNZContracts.API.Employees.WorkingPatterns.Create.route) }
            Self.record("XeroPayrollNZContracts.API.Employees.WorkingPatterns.Get.route", expected: 3) { Benchmark.consume(XeroPayrollNZContracts.API.Employees.WorkingPatterns.Get.route) }
            Self.record("XeroPayrollNZContracts.API.Employees.WorkingPatterns.Delete.route", expected: 3) { Benchmark.consume(XeroPayrollNZContracts.API.Employees.WorkingPatterns.Delete.route) }
            Self.record("XeroPayrollNZContracts.API.Employees.List.route", expected: 2) { Benchmark.consume(XeroPayrollNZContracts.API.Employees.List.route) }
            Self.record("XeroPayrollNZContracts.API.Employees.Create.route", expected: 2) { Benchmark.consume(XeroPayrollNZContracts.API.Employees.Create.route) }
            Self.record("XeroPayrollNZContracts.API.Employees.Get.route", expected: 2) { Benchmark.consume(XeroPayrollNZContracts.API.Employees.Get.route) }
            Self.record("XeroPayrollNZContracts.API.Employees.Update.route", expected: 2) { Benchmark.consume(XeroPayrollNZContracts.API.Employees.Update.route) }
            Self.record("XeroPayrollNZContracts.API.Employees.Employment.route", expected: 3) { Benchmark.consume(XeroPayrollNZContracts.API.Employees.Employment.route) }
            Self.record("XeroPayrollNZContracts.API.Employees.LeaveSetup.route", expected: 3) { Benchmark.consume(XeroPayrollNZContracts.API.Employees.LeaveSetup.route) }
            Self.record("XeroPayrollNZContracts.API.Employees.PayTemplateEarnings.route", expected: 3) { Benchmark.consume(XeroPayrollNZContracts.API.Employees.PayTemplateEarnings.route) }
            Self.record("XeroPayrollNZContracts.API.Deductions.List.route", expected: 2) { Benchmark.consume(XeroPayrollNZContracts.API.Deductions.List.route) }
            Self.record("XeroPayrollNZContracts.API.Deductions.Create.route", expected: 2) { Benchmark.consume(XeroPayrollNZContracts.API.Deductions.Create.route) }
            Self.record("XeroPayrollNZContracts.API.Deductions.Get.route", expected: 2) { Benchmark.consume(XeroPayrollNZContracts.API.Deductions.Get.route) }
            Self.record("XeroPayrollNZContracts.API.StatutoryDeductions.List.route", expected: 3) { Benchmark.consume(XeroPayrollNZContracts.API.StatutoryDeductions.List.route) }
            Self.record("XeroPayrollNZContracts.API.StatutoryDeductions.Get.route", expected: 3) { Benchmark.consume(XeroPayrollNZContracts.API.StatutoryDeductions.Get.route) }
            Self.record("XeroPayrollNZContracts.API.Superannuations.List.route", expected: 2) { Benchmark.consume(XeroPayrollNZContracts.API.Superannuations.List.route) }
            Self.record("XeroPayrollNZContracts.API.Superannuations.Create.route", expected: 2) { Benchmark.consume(XeroPayrollNZContracts.API.Superannuations.Create.route) }
            Self.record("XeroPayrollNZContracts.API.Superannuations.Get.route", expected: 2) { Benchmark.consume(XeroPayrollNZContracts.API.Superannuations.Get.route) }
            Self.record("XeroPayrollNZContracts.API.EarningsRates.List.route", expected: 2) { Benchmark.consume(XeroPayrollNZContracts.API.EarningsRates.List.route) }
            Self.record("XeroPayrollNZContracts.API.EarningsRates.Create.route", expected: 2) { Benchmark.consume(XeroPayrollNZContracts.API.EarningsRates.Create.route) }
            Self.record("XeroPayrollNZContracts.API.EarningsRates.Get.route", expected: 2) { Benchmark.consume(XeroPayrollNZContracts.API.EarningsRates.Get.route) }
            Self.record("XeroPayrollNZContracts.API.LeaveTypes.List.route", expected: 2) { Benchmark.consume(XeroPayrollNZContracts.API.LeaveTypes.List.route) }
            Self.record("XeroPayrollNZContracts.API.LeaveTypes.Create.route", expected: 2) { Benchmark.consume(XeroPayrollNZContracts.API.LeaveTypes.Create.route) }
            Self.record("XeroPayrollNZContracts.API.LeaveTypes.Get.route", expected: 2) { Benchmark.consume(XeroPayrollNZContracts.API.LeaveTypes.Get.route) }
            Self.record("XeroPayrollNZContracts.API.Reimbursements.List.route", expected: 2) { Benchmark.consume(XeroPayrollNZContracts.API.Reimbursements.List.route) }
            Self.record("XeroPayrollNZContracts.API.Reimbursements.Create.route", expected: 2) { Benchmark.consume(XeroPayrollNZContracts.API.Reimbursements.Create.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("XeroPayrollNZContracts.API.Reimbursements.Get.route", expected: 2) { Benchmark.consume(XeroPayrollNZContracts.API.Reimbursements.Get.route) }
            Self.record("XeroPayrollNZContracts.API.Timesheets.Lines.Create.route", expected: 3) { Benchmark.consume(XeroPayrollNZContracts.API.Timesheets.Lines.Create.route) }
            Self.record("XeroPayrollNZContracts.API.Timesheets.Lines.Update.route", expected: 3) { Benchmark.consume(XeroPayrollNZContracts.API.Timesheets.Lines.Update.route) }
            Self.record("XeroPayrollNZContracts.API.Timesheets.Lines.Delete.route", expected: 3) { Benchmark.consume(XeroPayrollNZContracts.API.Timesheets.Lines.Delete.route) }
            Self.record("XeroPayrollNZContracts.API.Timesheets.List.route", expected: 2) { Benchmark.consume(XeroPayrollNZContracts.API.Timesheets.List.route) }
            Self.record("XeroPayrollNZContracts.API.Timesheets.Create.route", expected: 2) { Benchmark.consume(XeroPayrollNZContracts.API.Timesheets.Create.route) }
            Self.record("XeroPayrollNZContracts.API.Timesheets.Get.route", expected: 2) { Benchmark.consume(XeroPayrollNZContracts.API.Timesheets.Get.route) }
            Self.record("XeroPayrollNZContracts.API.Timesheets.Delete.route", expected: 2) { Benchmark.consume(XeroPayrollNZContracts.API.Timesheets.Delete.route) }
            Self.record("XeroPayrollNZContracts.API.Timesheets.Approve.route", expected: 3) { Benchmark.consume(XeroPayrollNZContracts.API.Timesheets.Approve.route) }
            Self.record("XeroPayrollNZContracts.API.Timesheets.RevertToDraft.route", expected: 3) { Benchmark.consume(XeroPayrollNZContracts.API.Timesheets.RevertToDraft.route) }
            Self.record("XeroPayrollNZContracts.API.PayRunCalendars.List.route", expected: 2) { Benchmark.consume(XeroPayrollNZContracts.API.PayRunCalendars.List.route) }
            Self.record("XeroPayrollNZContracts.API.PayRunCalendars.Create.route", expected: 2) { Benchmark.consume(XeroPayrollNZContracts.API.PayRunCalendars.Create.route) }
            Self.record("XeroPayrollNZContracts.API.PayRunCalendars.Get.route", expected: 2) { Benchmark.consume(XeroPayrollNZContracts.API.PayRunCalendars.Get.route) }
            Self.record("XeroPayrollNZContracts.API.PayRuns.List.route", expected: 2) { Benchmark.consume(XeroPayrollNZContracts.API.PayRuns.List.route) }
            Self.record("XeroPayrollNZContracts.API.PayRuns.Create.route", expected: 2) { Benchmark.consume(XeroPayrollNZContracts.API.PayRuns.Create.route) }
            Self.record("XeroPayrollNZContracts.API.PayRuns.Get.route", expected: 2) { Benchmark.consume(XeroPayrollNZContracts.API.PayRuns.Get.route) }
            Self.record("XeroPayrollNZContracts.API.PaySlips.List.route", expected: 2) { Benchmark.consume(XeroPayrollNZContracts.API.PaySlips.List.route) }
            Self.record("XeroPayrollNZContracts.API.PaySlips.Get.route", expected: 2) { Benchmark.consume(XeroPayrollNZContracts.API.PaySlips.Get.route) }
            Self.record("XeroPayrollNZContracts.API.PaySlips.Update.route", expected: 2) { Benchmark.consume(XeroPayrollNZContracts.API.PaySlips.Update.route) }
            Self.record("XeroPayrollNZContracts.API.Settings.TrackingCategories.Get.route", expected: 3) { Benchmark.consume(XeroPayrollNZContracts.API.Settings.TrackingCategories.Get.route) }
            Self.record("XeroPayrollNZContracts.API.Settings.Get.route", expected: 2) { Benchmark.consume(XeroPayrollNZContracts.API.Settings.Get.route) }
        }
    }
#endif
