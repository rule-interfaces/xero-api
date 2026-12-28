public import Xero_Files_Types

extension Xero.Files.Path {
    public struct Associations: Sendable {
        package let contract: XeroFilesContracts.API
    }
}

extension Xero.Files.Path {
    public var associations: Xero.Files.Path.Associations { .init(contract: contract) }
}
