public import Xero_Files_Types

extension Xero.Files.Path {
    public struct Inbox: Sendable {
        package let contract: XeroFilesContracts.API
    }
}

extension Xero.Files.Path {
    public var inbox: Xero.Files.Path.Inbox { .init(contract: contract) }
}

extension Xero.Files.Path.Inbox {
    public func get() async throws(Xero.Files.Failure) -> Xero.Files.Folder { try await self.contract.inbox.get() }
}
