public import Coder
public import IETF_RFC_9562
public import Xero_Files_Types

extension Xero.Files.Path.File {
    public struct Object: Sendable {
        package let contract: XeroFilesContracts.API
        package let fileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let objectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Files.Path.File {
    public func object(_ objectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Files.Path.File.Object { .init(contract: contract, fileId: fileId, objectId: objectId) }
}

extension Xero.Files.Path.File.Object {
    public func delete() async throws(Xero.Files.Failure) { try await self.contract.files.associations.delete(fileId: self.fileId, objectId: self.objectId) }
}
