#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Xero_Payroll_AU_V2

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("XeroPayrollAUV2Contracts.API.Timesheets.Lines.Create.route", expected: 3) { Benchmark.consume(XeroPayrollAUV2Contracts.API.Timesheets.Lines.Create.route) }
            Self.record("XeroPayrollAUV2Contracts.API.Timesheets.Lines.Update.route", expected: 3) { Benchmark.consume(XeroPayrollAUV2Contracts.API.Timesheets.Lines.Update.route) }
            Self.record("XeroPayrollAUV2Contracts.API.Timesheets.Lines.Delete.route", expected: 3) { Benchmark.consume(XeroPayrollAUV2Contracts.API.Timesheets.Lines.Delete.route) }
            Self.record("XeroPayrollAUV2Contracts.API.Timesheets.List.route", expected: 2) { Benchmark.consume(XeroPayrollAUV2Contracts.API.Timesheets.List.route) }
            Self.record("XeroPayrollAUV2Contracts.API.Timesheets.Create.route", expected: 2) { Benchmark.consume(XeroPayrollAUV2Contracts.API.Timesheets.Create.route) }
            Self.record("XeroPayrollAUV2Contracts.API.Timesheets.Get.route", expected: 2) { Benchmark.consume(XeroPayrollAUV2Contracts.API.Timesheets.Get.route) }
            Self.record("XeroPayrollAUV2Contracts.API.Timesheets.Delete.route", expected: 2) { Benchmark.consume(XeroPayrollAUV2Contracts.API.Timesheets.Delete.route) }
            Self.record("XeroPayrollAUV2Contracts.API.Timesheets.Approve.route", expected: 3) { Benchmark.consume(XeroPayrollAUV2Contracts.API.Timesheets.Approve.route) }
            Self.record("XeroPayrollAUV2Contracts.API.Timesheets.RevertToDraft.route", expected: 3) { Benchmark.consume(XeroPayrollAUV2Contracts.API.Timesheets.RevertToDraft.route) }
        }
    }
#endif
