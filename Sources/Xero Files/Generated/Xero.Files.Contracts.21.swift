public import Coder
public import IETF_RFC_9562
public import Xero_Files_Types

extension Xero.Files.Path {
    public struct Folder: Sendable {
        package let contract: XeroFilesContracts.API
        package let folderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Files.Path {
    public func folder(_ folderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Files.Path.Folder { .init(contract: contract, folderId: folderId) }
}

extension Xero.Files.Path.Folder {
    public func get() async throws(Xero.Files.Failure) -> Xero.Files.Folder { try await self.contract.folders.get(folderId: self.folderId) }

    public func update(
        name: String? = nil,
        fileCount: Int64? = nil,
        email: String? = nil,
        isInbox: Bool? = nil,
        id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Files.Failure) -> Xero.Files.Folder {
        try await self.contract.folders.update(
            folderId: self.folderId,
            XeroFilesContracts.API.Folders.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            XeroFilesContracts.API.Folders.Request.Update(name: name, fileCount: fileCount, email: email, isInbox: isInbox, id: id)
        )
    }

    public func delete() async throws(Xero.Files.Failure) { try await self.contract.folders.delete(folderId: self.folderId) }
}
