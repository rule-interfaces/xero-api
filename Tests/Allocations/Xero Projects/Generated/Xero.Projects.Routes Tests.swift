#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Xero_Projects

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("XeroProjectsContracts.API.Projects.Tasks.List.route", expected: 3) { Benchmark.consume(XeroProjectsContracts.API.Projects.Tasks.List.route) }
            Self.record("XeroProjectsContracts.API.Projects.Tasks.Create.route", expected: 3) { Benchmark.consume(XeroProjectsContracts.API.Projects.Tasks.Create.route) }
            Self.record("XeroProjectsContracts.API.Projects.Tasks.Get.route", expected: 3) { Benchmark.consume(XeroProjectsContracts.API.Projects.Tasks.Get.route) }
            Self.record("XeroProjectsContracts.API.Projects.Tasks.Update.route", expected: 3) { Benchmark.consume(XeroProjectsContracts.API.Projects.Tasks.Update.route) }
            Self.record("XeroProjectsContracts.API.Projects.Tasks.Delete.route", expected: 3) { Benchmark.consume(XeroProjectsContracts.API.Projects.Tasks.Delete.route) }
            Self.record("XeroProjectsContracts.API.Projects.Time.List.route", expected: 3) { Benchmark.consume(XeroProjectsContracts.API.Projects.Time.List.route) }
            Self.record("XeroProjectsContracts.API.Projects.Time.Create.route", expected: 3) { Benchmark.consume(XeroProjectsContracts.API.Projects.Time.Create.route) }
            Self.record("XeroProjectsContracts.API.Projects.Time.Get.route", expected: 3) { Benchmark.consume(XeroProjectsContracts.API.Projects.Time.Get.route) }
            Self.record("XeroProjectsContracts.API.Projects.Time.Update.route", expected: 3) { Benchmark.consume(XeroProjectsContracts.API.Projects.Time.Update.route) }
            Self.record("XeroProjectsContracts.API.Projects.Time.Delete.route", expected: 3) { Benchmark.consume(XeroProjectsContracts.API.Projects.Time.Delete.route) }
            Self.record("XeroProjectsContracts.API.Projects.List.route", expected: 2) { Benchmark.consume(XeroProjectsContracts.API.Projects.List.route) }
            Self.record("XeroProjectsContracts.API.Projects.Create.route", expected: 2) { Benchmark.consume(XeroProjectsContracts.API.Projects.Create.route) }
            Self.record("XeroProjectsContracts.API.Projects.Get.route", expected: 2) { Benchmark.consume(XeroProjectsContracts.API.Projects.Get.route) }
            Self.record("XeroProjectsContracts.API.Projects.Update.route", expected: 2) { Benchmark.consume(XeroProjectsContracts.API.Projects.Update.route) }
            Self.record("XeroProjectsContracts.API.Projects.UpdateProjectId.route", expected: 2) { Benchmark.consume(XeroProjectsContracts.API.Projects.UpdateProjectId.route) }
            Self.record("XeroProjectsContracts.API.ProjectsUsers.List.route", expected: 2) { Benchmark.consume(XeroProjectsContracts.API.ProjectsUsers.List.route) }
        }
    }
#endif
