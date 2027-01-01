public import Coder
public import IETF_RFC_4648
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
        body: IETF.RFC.`4648`.Base64.Bytes,
        name: String,
        filename: String,
        mimeType: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Files.Failure) -> Xero.Files.FileObject {
        try await self.contract.files.create(
            folderId: self.folderId,
            XeroFilesContracts.API.Files.Request.CreateFolderIdHeaders(idempotencyKey: idempotencyKey),
            XeroFilesContracts.API.Files.Request.CreateFolderId(body: body, name: name, filename: filename, mimeType: mimeType)
        )
    }
}
