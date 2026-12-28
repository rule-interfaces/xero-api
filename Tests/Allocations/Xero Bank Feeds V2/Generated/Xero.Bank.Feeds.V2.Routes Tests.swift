#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Xero_Bank_Feeds_V2

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("XeroBankFeedsV2Contracts.API.FeedConnections.ExistingAccount.Create.route", expected: 2) {
                Benchmark.consume(XeroBankFeedsV2Contracts.API.FeedConnections.ExistingAccount.Create.route)
            }
            Self.record("XeroBankFeedsV2Contracts.API.FeedConnections.NewAccount.Create.route", expected: 2) {
                Benchmark.consume(XeroBankFeedsV2Contracts.API.FeedConnections.NewAccount.Create.route)
            }
            Self.record("XeroBankFeedsV2Contracts.API.FeedConnections.DeleteRequests.Delete.route", expected: 2) {
                Benchmark.consume(XeroBankFeedsV2Contracts.API.FeedConnections.DeleteRequests.Delete.route)
            }
            Self.record("XeroBankFeedsV2Contracts.API.FeedConnections.List.route", expected: 2) { Benchmark.consume(XeroBankFeedsV2Contracts.API.FeedConnections.List.route) }
            Self.record("XeroBankFeedsV2Contracts.API.FeedConnections.Get.route", expected: 2) { Benchmark.consume(XeroBankFeedsV2Contracts.API.FeedConnections.Get.route) }
        }
    }
#endif
