public import Coder
public import IETF_RFC_9562
public import JSON
public import Xero_Files_Types

extension Xero.Files.Path.Associations {
    public struct Count: Sendable {
        package let contract: XeroFilesContracts.API
    }
}

extension Xero.Files.Path.Associations {
    public var count: Xero.Files.Path.Associations.Count { .init(contract: contract) }
}

extension Xero.Files.Path.Associations.Count {
    public func get(objectIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]) async throws(Xero.Files.Failure) -> JSON {
        try await self.contract.associations.count.get(XeroFilesContracts.API.Associations.Count.Request.GetQuery(objectIds: objectIds))
    }
}
