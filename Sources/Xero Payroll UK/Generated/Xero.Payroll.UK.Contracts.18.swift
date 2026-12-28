public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562
public import Xero_Payroll_UK_Types

extension XeroPayrollUKContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EarningsOrders: EarningsOrders.Interface, Sendable {
        public protocol Interface {
            func list(_ query: XeroPayrollUKContracts.API.EarningsOrders.Request.ListQuery) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EarningsOrders
            func get(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EarningsOrderObject
        }
    }
}

extension XeroPayrollUKContracts.API.EarningsOrders: HTTP.Interface {}

extension XeroPayrollUKContracts.API.EarningsOrders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/EarningsOrders"
        HTTP.Query.form(XeroPayrollUKContracts.API.EarningsOrders.Request.ListQuery.self)
    }
}

extension XeroPayrollUKContracts.API.EarningsOrders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/EarningsOrders"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroPayrollUKContracts.API.EarningsOrders {
    public enum Request {}
}

extension XeroPayrollUKContracts.API.EarningsOrders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?

        public init(page: Int64? = nil) {
            self.page = page
        }
    }
}
