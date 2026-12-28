public import Coder
public import IETF_RFC_9562
public import Xero_Files_Types

extension Xero.Files.Path.File {
    public struct Associations: Sendable {
        package let contract: XeroFilesContracts.API
        package let fileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Files.Path.File {
    public var associations: Xero.Files.Path.File.Associations { .init(contract: contract, fileId: fileId) }
}

extension Xero.Files.Path.File.Associations {
    public func list() async throws(Xero.Files.Failure) -> [Xero.Files.Association] { try await self.contract.files.associations.list(fileId: self.fileId) }

    public func create(
        _ headers: XeroFilesContracts.API.Files.Associations.Request.CreateHeaders,
        _ request: XeroFilesContracts.API.Files.Associations.Request.Create
    ) async throws(Xero.Files.Failure) -> Xero.Files.Association {
        try await self.contract.files.associations.create(fileId: self.fileId, headers, request)
    }
}
