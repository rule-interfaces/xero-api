#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Xero_Assets

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("XeroAssetsContracts.API.Assets.List.route", expected: 2) { Benchmark.consume(XeroAssetsContracts.API.Assets.List.route) }
            Self.record("XeroAssetsContracts.API.Assets.Create.route", expected: 2) { Benchmark.consume(XeroAssetsContracts.API.Assets.Create.route) }
            Self.record("XeroAssetsContracts.API.Assets.Get.route", expected: 2) { Benchmark.consume(XeroAssetsContracts.API.Assets.Get.route) }
            Self.record("XeroAssetsContracts.API.AssetTypes.List.route", expected: 2) { Benchmark.consume(XeroAssetsContracts.API.AssetTypes.List.route) }
            Self.record("XeroAssetsContracts.API.AssetTypes.Create.route", expected: 2) { Benchmark.consume(XeroAssetsContracts.API.AssetTypes.Create.route) }
            Self.record("XeroAssetsContracts.API.Settings.Get.route", expected: 2) { Benchmark.consume(XeroAssetsContracts.API.Settings.Get.route) }
        }
    }
#endif
