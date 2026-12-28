public import Xero_Files_Types

extension Xero.Files.Path {
    public struct Files: Sendable {
        package let contract: XeroFilesContracts.API
    }
}

extension Xero.Files.Path {
    public var files: Xero.Files.Path.Files { .init(contract: contract) }
}

extension Xero.Files.Path.Files {
    public func list(
        pagesize: Int64? = nil,
        page: Int64? = nil,
        sort: XeroFilesContracts.API.Files.Request.ListQuery.Sort? = nil,
        direction: XeroFilesContracts.API.Files.Request.ListQuery.Direction? = nil
    ) async throws(Xero.Files.Failure) -> Xero.Files.Files {
        try await self.contract.files.list(XeroFilesContracts.API.Files.Request.ListQuery(pagesize: pagesize, page: page, sort: sort, direction: direction))
    }

    public func create(
        _ headers: XeroFilesContracts.API.Files.Request.CreateHeaders2,
        _ request: XeroFilesContracts.API.Files.Request.CreateHeaders
    ) async throws(Xero.Files.Failure) -> Xero.Files.FileObject {
        try await self.contract.files.create(headers, request)
    }
}
