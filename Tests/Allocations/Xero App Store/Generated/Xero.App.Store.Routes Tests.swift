#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Xero_App_Store

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("XeroAppStoreContracts.API.Subscriptions.Items.UsageRecords.Create.route", expected: 4) {
                Benchmark.consume(XeroAppStoreContracts.API.Subscriptions.Items.UsageRecords.Create.route)
            }
            Self.record("XeroAppStoreContracts.API.Subscriptions.Items.UsageRecords.Replace.route", expected: 4) {
                Benchmark.consume(XeroAppStoreContracts.API.Subscriptions.Items.UsageRecords.Replace.route)
            }
            Self.record("XeroAppStoreContracts.API.Subscriptions.UsageRecords.List.route", expected: 3) { Benchmark.consume(XeroAppStoreContracts.API.Subscriptions.UsageRecords.List.route) }
            Self.record("XeroAppStoreContracts.API.Subscriptions.Get.route", expected: 2) { Benchmark.consume(XeroAppStoreContracts.API.Subscriptions.Get.route) }
        }
    }
#endif
