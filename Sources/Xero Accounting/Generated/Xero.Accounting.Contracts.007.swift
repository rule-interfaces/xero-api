import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct BrandingThemes: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path {
    public var brandingThemes: Xero.Accounting.Path.BrandingThemes { .init(contract: contract) }
}

extension Xero.Accounting.Path.BrandingThemes {
    public func list() async throws(Xero.Accounting.Failure) -> Xero.Accounting.BrandingThemes { try await self.contract.brandingThemes.list() }
}
