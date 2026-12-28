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
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Xero_Payroll_UK_Types

extension XeroPayrollUKContracts.API.Employees {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ukopeningbalances: Ukopeningbalances.Interface, Sendable {
        public protocol Interface {
            func get(employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EmployeeOpeningBalancesObject
            func create(
                employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroPayrollUKContracts.API.Employees.Ukopeningbalances.Request.CreateHeaders,
                _ request: XeroPayrollUKContracts.API.Employees.Ukopeningbalances.Request.Create
            ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EmployeeOpeningBalancesObject
            func update(
                employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroPayrollUKContracts.API.Employees.Ukopeningbalances.Request.UpdateHeaders,
                _ request: XeroPayrollUKContracts.API.Employees.Ukopeningbalances.Request.Update
            ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EmployeeOpeningBalancesObject
        }
    }
}

extension XeroPayrollUKContracts.API.Employees.Ukopeningbalances: HTTP.Interface {}

extension XeroPayrollUKContracts.API.Employees.Ukopeningbalances.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/Employees"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "ukopeningbalances"
    }
}

extension XeroPayrollUKContracts.API.Employees.Ukopeningbalances.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "payroll.xro/2.0/Employees"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "ukopeningbalances"
        HTTP.Header.record(XeroPayrollUKContracts.API.Employees.Ukopeningbalances.Request.CreateHeaders.self)
        HTTP.Body.json(XeroPayrollUKContracts.API.Employees.Ukopeningbalances.Request.Create.self)
    }
}

extension XeroPayrollUKContracts.API.Employees.Ukopeningbalances.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "payroll.xro/2.0/Employees"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "ukopeningbalances"
        HTTP.Header.record(XeroPayrollUKContracts.API.Employees.Ukopeningbalances.Request.UpdateHeaders.self)
        HTTP.Body.json(XeroPayrollUKContracts.API.Employees.Ukopeningbalances.Request.Update.self)
    }
}

extension XeroPayrollUKContracts.API.Employees.Ukopeningbalances {
    public enum Request {}
}

extension XeroPayrollUKContracts.API.Employees.Ukopeningbalances.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollUKContracts.API.Employees.Ukopeningbalances.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("statutoryAdoptionPay")
        public var statutoryAdoptionPay: Double?
        @Named("statutoryMaternityPay")
        public var statutoryMaternityPay: Double?
        @Named("statutoryPaternityPay")
        public var statutoryPaternityPay: Double?
        @Named("statutorySharedParentalPay")
        public var statutorySharedParentalPay: Double?
        @Named("statutorySickPay")
        public var statutorySickPay: Double?
        @Named("priorEmployeeNumber")
        public var priorEmployeeNumber: Double?

        public init(
            statutoryAdoptionPay: Double? = nil,
            statutoryMaternityPay: Double? = nil,
            statutoryPaternityPay: Double? = nil,
            statutorySharedParentalPay: Double? = nil,
            statutorySickPay: Double? = nil,
            priorEmployeeNumber: Double? = nil
        ) {
            self.statutoryAdoptionPay = statutoryAdoptionPay
            self.statutoryMaternityPay = statutoryMaternityPay
            self.statutoryPaternityPay = statutoryPaternityPay
            self.statutorySharedParentalPay = statutorySharedParentalPay
            self.statutorySickPay = statutorySickPay
            self.priorEmployeeNumber = priorEmployeeNumber
        }
    }
}

extension XeroPayrollUKContracts.API.Employees.Ukopeningbalances.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollUKContracts.API.Employees.Ukopeningbalances.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("statutoryAdoptionPay")
        public var statutoryAdoptionPay: Double?
        @Named("statutoryMaternityPay")
        public var statutoryMaternityPay: Double?
        @Named("statutoryPaternityPay")
        public var statutoryPaternityPay: Double?
        @Named("statutorySharedParentalPay")
        public var statutorySharedParentalPay: Double?
        @Named("statutorySickPay")
        public var statutorySickPay: Double?
        @Named("priorEmployeeNumber")
        public var priorEmployeeNumber: Double?

        public init(
            statutoryAdoptionPay: Double? = nil,
            statutoryMaternityPay: Double? = nil,
            statutoryPaternityPay: Double? = nil,
            statutorySharedParentalPay: Double? = nil,
            statutorySickPay: Double? = nil,
            priorEmployeeNumber: Double? = nil
        ) {
            self.statutoryAdoptionPay = statutoryAdoptionPay
            self.statutoryMaternityPay = statutoryMaternityPay
            self.statutoryPaternityPay = statutoryPaternityPay
            self.statutorySharedParentalPay = statutorySharedParentalPay
            self.statutorySickPay = statutorySickPay
            self.priorEmployeeNumber = priorEmployeeNumber
        }
    }
}

extension XeroPayrollUKContracts.API.Employees.Ukopeningbalances.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroPayrollUKContracts.API.Employees.Ukopeningbalances.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollUKContracts.API.Employees.Ukopeningbalances.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroPayrollUKContracts.API.Employees.Ukopeningbalances.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
