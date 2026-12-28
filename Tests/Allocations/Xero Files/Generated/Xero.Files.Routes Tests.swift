#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Xero_Files

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("XeroFilesContracts.API.Files.Content.Get.route", expected: 3) { Benchmark.consume(XeroFilesContracts.API.Files.Content.Get.route) }
            Self.record("XeroFilesContracts.API.Files.Associations.List.route", expected: 3) { Benchmark.consume(XeroFilesContracts.API.Files.Associations.List.route) }
            Self.record("XeroFilesContracts.API.Files.Associations.Create.route", expected: 3) { Benchmark.consume(XeroFilesContracts.API.Files.Associations.Create.route) }
            Self.record("XeroFilesContracts.API.Files.Associations.Delete.route", expected: 3) { Benchmark.consume(XeroFilesContracts.API.Files.Associations.Delete.route) }
            Self.record("XeroFilesContracts.API.Files.List.route", expected: 2) { Benchmark.consume(XeroFilesContracts.API.Files.List.route) }
            Self.record("XeroFilesContracts.API.Files.CreateHeaders.route", expected: 2) { Benchmark.consume(XeroFilesContracts.API.Files.CreateHeaders.route) }
            Self.record("XeroFilesContracts.API.Files.Get.route", expected: 2) { Benchmark.consume(XeroFilesContracts.API.Files.Get.route) }
            Self.record("XeroFilesContracts.API.Files.Update.route", expected: 2) { Benchmark.consume(XeroFilesContracts.API.Files.Update.route) }
            Self.record("XeroFilesContracts.API.Files.Delete.route", expected: 2) { Benchmark.consume(XeroFilesContracts.API.Files.Delete.route) }
            Self.record("XeroFilesContracts.API.Files.CreateFolderId.route", expected: 2) { Benchmark.consume(XeroFilesContracts.API.Files.CreateFolderId.route) }
            Self.record("XeroFilesContracts.API.Associations.Count.Get.route", expected: 2) { Benchmark.consume(XeroFilesContracts.API.Associations.Count.Get.route) }
            Self.record("XeroFilesContracts.API.Associations.List.route", expected: 3) { Benchmark.consume(XeroFilesContracts.API.Associations.List.route) }
            Self.record("XeroFilesContracts.API.Folders.List.route", expected: 2) { Benchmark.consume(XeroFilesContracts.API.Folders.List.route) }
            Self.record("XeroFilesContracts.API.Folders.Create.route", expected: 2) { Benchmark.consume(XeroFilesContracts.API.Folders.Create.route) }
            Self.record("XeroFilesContracts.API.Folders.Get.route", expected: 2) { Benchmark.consume(XeroFilesContracts.API.Folders.Get.route) }
            Self.record("XeroFilesContracts.API.Folders.Update.route", expected: 2) { Benchmark.consume(XeroFilesContracts.API.Folders.Update.route) }
            Self.record("XeroFilesContracts.API.Folders.Delete.route", expected: 2) { Benchmark.consume(XeroFilesContracts.API.Folders.Delete.route) }
            Self.record("XeroFilesContracts.API.Inbox.Get.route", expected: 2) { Benchmark.consume(XeroFilesContracts.API.Inbox.Get.route) }
        }
    }
#endif
