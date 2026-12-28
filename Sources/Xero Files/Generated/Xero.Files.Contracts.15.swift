public import Coder
public import IETF_RFC_9562
public import Xero_Files_Types

extension Xero.Files.Path {
    public struct File: Sendable {
        package let contract: XeroFilesContracts.API
        package let fileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Files.Path {
    public func file(_ fileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Files.Path.File { .init(contract: contract, fileId: fileId) }
}

extension Xero.Files.Path.File {
    public func get() async throws(Xero.Files.Failure) -> Xero.Files.FileObject { try await self.contract.files.get(fileId: self.fileId) }

    public func update(
        _ headers: XeroFilesContracts.API.Files.Request.UpdateHeaders,
        _ request: XeroFilesContracts.API.Files.Request.Update
    ) async throws(Xero.Files.Failure) -> Xero.Files.FileObject {
        try await self.contract.files.update(fileId: self.fileId, headers, request)
    }

    public func delete() async throws(Xero.Files.Failure) { try await self.contract.files.delete(fileId: self.fileId) }
}
