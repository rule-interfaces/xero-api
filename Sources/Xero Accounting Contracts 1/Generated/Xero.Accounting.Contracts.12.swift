public import Coder
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562
public import Xero_Accounting_Types

extension XeroAccountingContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BrandingThemes: BrandingThemes.Interface, Sendable {
        public protocol Interface {
            var paymentServices: XeroAccountingContracts1.BrandingThemes.PaymentServices { get }
            func list() async throws(Xero.Accounting.Failure) -> Xero.Accounting.BrandingThemes
            func get(brandingThemeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Accounting.Failure) -> Xero.Accounting.BrandingThemes
        }
    }
}

extension XeroAccountingContracts1.BrandingThemes: HTTP.Interface {}

extension XeroAccountingContracts1.BrandingThemes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/BrandingThemes"
    }
}

extension XeroAccountingContracts1.BrandingThemes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/BrandingThemes"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}
