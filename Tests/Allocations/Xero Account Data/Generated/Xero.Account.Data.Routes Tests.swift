#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Xero_Account_Data

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("XeroAccountDataContracts.API.AccountBalances.List.route", expected: 3) { Benchmark.consume(XeroAccountDataContracts.API.AccountBalances.List.route) }
            Self.record("XeroAccountDataContracts.API.AccountMovements.List.route", expected: 3) { Benchmark.consume(XeroAccountDataContracts.API.AccountMovements.List.route) }
            Self.record("XeroAccountDataContracts.API.AccountTransactions.List.route", expected: 5) { Benchmark.consume(XeroAccountDataContracts.API.AccountTransactions.List.route) }
        }
    }
#endif
