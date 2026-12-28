#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Xero_Identity

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("XeroIdentityContracts.API.Connections.List.route", expected: 2) { Benchmark.consume(XeroIdentityContracts.API.Connections.List.route) }
            Self.record("XeroIdentityContracts.API.Connections.Delete.route", expected: 2) { Benchmark.consume(XeroIdentityContracts.API.Connections.Delete.route) }
        }
    }
#endif
