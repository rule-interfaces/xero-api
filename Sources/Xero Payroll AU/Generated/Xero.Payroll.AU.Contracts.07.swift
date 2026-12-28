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
public import Xero_Payroll_AU_Types

extension XeroPayrollAUContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Payslip: Payslip.Interface, Sendable {
        public protocol Interface {
            func get(payslipId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.PayslipObject
            func update(
                payslipId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroPayrollAUContracts.API.Payslip.Request.UpdateHeaders,
                _ request: [Xero.Payroll.AU.PayslipLines]
            ) async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.Payslips
        }
    }
}

extension XeroPayrollAUContracts.API.Payslip: HTTP.Interface {}

extension XeroPayrollAUContracts.API.Payslip.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/1.0/Payslip"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroPayrollAUContracts.API.Payslip.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "payroll.xro/1.0/Payslip"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Header.record(XeroPayrollAUContracts.API.Payslip.Request.UpdateHeaders.self)
        HTTP.Body.json([Xero.Payroll.AU.PayslipLines].self)
    }
}

extension XeroPayrollAUContracts.API.Payslip {
    public enum Request {}
}

extension XeroPayrollAUContracts.API.Payslip.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollAUContracts.API.Payslip.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroPayrollAUContracts.API.Payslip.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
