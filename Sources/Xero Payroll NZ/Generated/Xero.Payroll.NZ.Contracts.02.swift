public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562
public import Xero_Payroll_NZ_Types

extension XeroPayrollNZContracts.API.Employees {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OpeningBalances: OpeningBalances.Interface, Sendable {
        public protocol Interface {
            func list(employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EmployeeOpeningBalancesObject
            func create(
                employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroPayrollNZContracts.API.Employees.OpeningBalances.Request.CreateHeaders,
                _ request: [Xero.Payroll.NZ.EmployeeOpeningBalance]
            ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EmployeeOpeningBalancesObject
        }
    }
}

extension XeroPayrollNZContracts.API.Employees.OpeningBalances: HTTP.Interface {}

extension XeroPayrollNZContracts.API.Employees.OpeningBalances.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/Employees"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "OpeningBalances"
    }
}

extension XeroPayrollNZContracts.API.Employees.OpeningBalances.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "payroll.xro/2.0/Employees"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "OpeningBalances"
        HTTP.Header.record(XeroPayrollNZContracts.API.Employees.OpeningBalances.Request.CreateHeaders.self)
        HTTP.Body.json([Xero.Payroll.NZ.EmployeeOpeningBalance].self)
    }
}

extension XeroPayrollNZContracts.API.Employees.OpeningBalances {
    public enum Request {}
}

extension XeroPayrollNZContracts.API.Employees.OpeningBalances.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollNZContracts.API.Employees.OpeningBalances.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroPayrollNZContracts.API.Employees.OpeningBalances.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
