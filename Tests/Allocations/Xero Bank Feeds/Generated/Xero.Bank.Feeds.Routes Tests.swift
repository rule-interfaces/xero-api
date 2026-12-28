#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Xero_Bank_Feeds

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("XeroBankFeedsContracts.API.FeedConnections.DeleteRequests.Delete.route", expected: 2) {
                Benchmark.consume(XeroBankFeedsContracts.API.FeedConnections.DeleteRequests.Delete.route)
            }
            Self.record("XeroBankFeedsContracts.API.FeedConnections.List.route", expected: 2) { Benchmark.consume(XeroBankFeedsContracts.API.FeedConnections.List.route) }
            Self.record("XeroBankFeedsContracts.API.FeedConnections.Create.route", expected: 2) { Benchmark.consume(XeroBankFeedsContracts.API.FeedConnections.Create.route) }
            Self.record("XeroBankFeedsContracts.API.FeedConnections.Get.route", expected: 2) { Benchmark.consume(XeroBankFeedsContracts.API.FeedConnections.Get.route) }
            Self.record("XeroBankFeedsContracts.API.Statements.List.route", expected: 2) { Benchmark.consume(XeroBankFeedsContracts.API.Statements.List.route) }
            Self.record("XeroBankFeedsContracts.API.Statements.Create.route", expected: 2) { Benchmark.consume(XeroBankFeedsContracts.API.Statements.Create.route) }
            Self.record("XeroBankFeedsContracts.API.Statements.Get.route", expected: 2) { Benchmark.consume(XeroBankFeedsContracts.API.Statements.Get.route) }
        }
    }
#endif
