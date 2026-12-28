public import Xero_Files_Types

extension Xero.Files {
    public struct Path: Sendable {
        package let contract: XeroFilesContracts.API

        public init(_ api: XeroFilesContracts.API) { contract = api }
    }
}
