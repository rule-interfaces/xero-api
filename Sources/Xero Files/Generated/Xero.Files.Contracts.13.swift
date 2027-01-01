public import Coder
public import IETF_RFC_9562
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
        name: String? = nil,
        fileCount: Int64? = nil,
        email: String? = nil,
        isInbox: Bool? = nil,
        id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Files.Failure) -> Xero.Files.Folder {
        try await self.contract.folders.create(
            XeroFilesContracts.API.Folders.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroFilesContracts.API.Folders.Request.Create(name: name, fileCount: fileCount, email: email, isInbox: isInbox, id: id)
        )
    }
}
