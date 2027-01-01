public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path.BrandingTheme {
    public struct PaymentServices: Sendable {
        package let contract: XeroAccountingContracts.API
        package let brandingThemeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path.BrandingTheme {
    public var paymentServices: Xero.Accounting.Path.BrandingTheme.PaymentServices { .init(contract: contract, brandingThemeId: brandingThemeId) }
}

extension Xero.Accounting.Path.BrandingTheme.PaymentServices {
    public func list() async throws(Xero.Accounting.Failure) -> Xero.Accounting.PaymentServices { try await self.contract.brandingThemes.paymentServices.list(brandingThemeId: self.brandingThemeId) }

    public func create(paymentServices: [Xero.Accounting.PaymentService]? = nil, idempotencyKey: String? = nil) async throws(Xero.Accounting.Failure) -> Xero.Accounting.PaymentServices {
        try await self.contract.brandingThemes.paymentServices.create(
            brandingThemeId: self.brandingThemeId,
            XeroAccountingContracts1.BrandingThemes.PaymentServices.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts1.BrandingThemes.PaymentServices.Request.Create(paymentServices: paymentServices)
        )
    }
}
