public import Coder
public import IETF_RFC_3339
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
        sendWithObject: Bool? = nil,
        name: String? = nil,
        size: Int64? = nil,
        createdDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        associationDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        fileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        objectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        objectGroup: XeroFilesContracts.API.Files.Associations.Request.Create.ObjectGroup? = nil,
        objectType: XeroFilesContracts.API.Files.Associations.Request.Create.ObjectType? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Files.Failure) -> Xero.Files.Association {
        try await self.contract.files.associations.create(
            fileId: self.fileId,
            XeroFilesContracts.API.Files.Associations.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroFilesContracts.API.Files.Associations.Request.Create(
                sendWithObject: sendWithObject,
                name: name,
                size: size,
                createdDateUtc: createdDateUtc,
                associationDateUtc: associationDateUtc,
                fileId: fileId,
                objectId: objectId,
                objectGroup: objectGroup,
                objectType: objectType
            )
        )
    }
}
