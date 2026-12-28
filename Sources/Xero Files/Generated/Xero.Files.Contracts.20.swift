public import Coder
public import IETF_RFC_9562
public import Xero_Files_Types

extension Xero.Files.Path {
    public struct Object: Sendable {
        package let contract: XeroFilesContracts.API
        package let objectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Files.Path {
    public func object(_ objectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Files.Path.Object { .init(contract: contract, objectId: objectId) }
}

extension Xero.Files.Path.Object {
    public func list(
        pagesize: Int64? = nil,
        page: Int64? = nil,
        sort: XeroFilesContracts.API.Associations.Request.ListQuery.Sort? = nil,
        direction: XeroFilesContracts.API.Associations.Request.ListQuery.Direction? = nil
    ) async throws(Xero.Files.Failure) -> [Xero.Files.Association] {
        try await self.contract.associations.list(objectId: self.objectId, XeroFilesContracts.API.Associations.Request.ListQuery(pagesize: pagesize, page: page, sort: sort, direction: direction))
    }
}
