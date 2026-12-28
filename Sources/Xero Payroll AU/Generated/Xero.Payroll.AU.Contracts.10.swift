import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Xero_Payroll_AU_Types

extension XeroPayrollAUContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SuperfundProducts: SuperfundProducts.Interface, Sendable {
        public protocol Interface {
            func list(_ query: XeroPayrollAUContracts.API.SuperfundProducts.Request.ListQuery) async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.SuperFundProducts
        }
    }
}

extension XeroPayrollAUContracts.API.SuperfundProducts: HTTP.Interface {}

extension XeroPayrollAUContracts.API.SuperfundProducts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/1.0/SuperfundProducts"
        HTTP.Query.form(XeroPayrollAUContracts.API.SuperfundProducts.Request.ListQuery.self)
    }
}

extension XeroPayrollAUContracts.API.SuperfundProducts {
    public enum Request {}
}

extension XeroPayrollAUContracts.API.SuperfundProducts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("ABN")
        public var abn: String?
        @Named("USI")
        public var usi: String?

        public init(abn: String? = nil, usi: String? = nil) {
            self.abn = abn
            self.usi = usi
        }
    }
}
