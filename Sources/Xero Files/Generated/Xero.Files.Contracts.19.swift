public import Coder
public import IETF_RFC_9562
public import Xero_Files_Types

extension Xero.Files.Path {
    public struct FolderFiles: Sendable {
        package let contract: XeroFilesContracts.API
        package let folderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Files.Path {
    public func folderFiles(_ folderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Files.Path.FolderFiles { .init(contract: contract, folderId: folderId) }
}

extension Xero.Files.Path.FolderFiles {
    public func create(
        _ headers: XeroFilesContracts.API.Files.Request.CreateFolderIdHeaders,
        _ request: XeroFilesContracts.API.Files.Request.CreateFolderId
    ) async throws(Xero.Files.Failure) -> Xero.Files.FileObject {
        try await self.contract.files.create(folderId: self.folderId, headers, request)
    }
}
