public import Byte
public import Coder
public import IETF_RFC_9562
public import Xero_Files_Types

extension Xero.Files.Path.File {
    public struct Content: Sendable {
        package let contract: XeroFilesContracts.API
        package let fileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Files.Path.File {
    public var content: Xero.Files.Path.File.Content { .init(contract: contract, fileId: fileId) }
}

extension Xero.Files.Path.File.Content {
    public func get() async throws(Xero.Files.Failure) -> [Byte] { try await self.contract.files.content.get(fileId: self.fileId) }
}
