public import Xero_Files_Types

extension Xero.Files.Path {
    public struct Folders: Sendable {
        package let contract: XeroFilesContracts.API
    }
}

extension Xero.Files.Path {
    public var folders: Xero.Files.Path.Folders { .init(contract: contract) }
}

extension Xero.Files.Path.Folders {
    public func list(sort: XeroFilesContracts.API.Folders.Request.ListQuery.Sort? = nil) async throws(Xero.Files.Failure) -> [Xero.Files.Folder] {
        try await self.contract.folders.list(XeroFilesContracts.API.Folders.Request.ListQuery(sort: sort))
    }

    public func create(
        _ headers: XeroFilesContracts.API.Folders.Request.CreateHeaders,
        _ request: XeroFilesContracts.API.Folders.Request.Create
    ) async throws(Xero.Files.Failure) -> Xero.Files.Folder {
        try await self.contract.folders.create(headers, request)
    }
}
