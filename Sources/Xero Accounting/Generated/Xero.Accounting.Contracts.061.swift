public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct BrandingTheme: Sendable {
        package let contract: XeroAccountingContracts.API
        package let brandingThemeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path {
    public func brandingTheme(_ brandingThemeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Accounting.Path.BrandingTheme { .init(contract: contract, brandingThemeId: brandingThemeId) }
}

extension Xero.Accounting.Path.BrandingTheme {
    public func get() async throws(Xero.Accounting.Failure) -> Xero.Accounting.BrandingThemes { try await self.contract.brandingThemes.get(brandingThemeId: self.brandingThemeId) }
}
