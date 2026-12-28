public import Xero_Projects_Types

extension Xero.Projects {
    public struct Path: Sendable {
        package let contract: XeroProjectsContracts.API

        public init(_ api: XeroProjectsContracts.API) { contract = api }
    }
}
