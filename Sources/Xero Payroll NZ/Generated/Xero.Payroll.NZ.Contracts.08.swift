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
public import Xero_Payroll_NZ_Types

extension XeroPayrollNZContracts.API.Employees.PayTemplates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Earnings: Earnings.Interface, Sendable {
        public protocol Interface {
            func create(
                employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroPayrollNZContracts.API.Employees.PayTemplates.Earnings.Request.CreateHeaders,
                _ request: XeroPayrollNZContracts.API.Employees.PayTemplates.Earnings.Request.Create
            ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EarningsTemplateObject
            func update(
                employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                payTemplateEarningId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroPayrollNZContracts.API.Employees.PayTemplates.Earnings.Request.UpdateHeaders,
                _ request: XeroPayrollNZContracts.API.Employees.PayTemplates.Earnings.Request.Update
            ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EarningsTemplateObject
            func delete(
                employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                payTemplateEarningId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EarningsTemplateObject
        }
    }
}

extension XeroPayrollNZContracts.API.Employees.PayTemplates.Earnings: HTTP.Interface {}

extension XeroPayrollNZContracts.API.Employees.PayTemplates.Earnings.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "payroll.xro/2.0/Employees"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "PayTemplates/Earnings"
        HTTP.Header.record(XeroPayrollNZContracts.API.Employees.PayTemplates.Earnings.Request.CreateHeaders.self)
        HTTP.Body.json(XeroPayrollNZContracts.API.Employees.PayTemplates.Earnings.Request.Create.self)
    }
}

extension XeroPayrollNZContracts.API.Employees.PayTemplates.Earnings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "payroll.xro/2.0/Employees"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "PayTemplates/Earnings"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Header.record(XeroPayrollNZContracts.API.Employees.PayTemplates.Earnings.Request.UpdateHeaders.self)
        HTTP.Body.json(XeroPayrollNZContracts.API.Employees.PayTemplates.Earnings.Request.Update.self)
    }
}

extension XeroPayrollNZContracts.API.Employees.PayTemplates.Earnings.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "payroll.xro/2.0/Employees"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "PayTemplates/Earnings"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroPayrollNZContracts.API.Employees.PayTemplates.Earnings {
    public enum Request {}
}

extension XeroPayrollNZContracts.API.Employees.PayTemplates.Earnings.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollNZContracts.API.Employees.PayTemplates.Earnings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("payTemplateEarningID")
        public var payTemplateEarningId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("ratePerUnit")
        public var ratePerUnit: Double?
        @Named("numberOfUnits")
        public var numberOfUnits: Double?
        @Named("fixedAmount")
        public var fixedAmount: Double?
        @Named("earningsRateID")
        public var earningsRateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var name: String?

        public init(
            payTemplateEarningId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            ratePerUnit: Double? = nil,
            numberOfUnits: Double? = nil,
            fixedAmount: Double? = nil,
            earningsRateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            name: String? = nil
        ) {
            self.payTemplateEarningId = payTemplateEarningId
            self.ratePerUnit = ratePerUnit
            self.numberOfUnits = numberOfUnits
            self.fixedAmount = fixedAmount
            self.earningsRateId = earningsRateId
            self.name = name
        }
    }
}

extension XeroPayrollNZContracts.API.Employees.PayTemplates.Earnings.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollNZContracts.API.Employees.PayTemplates.Earnings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("payTemplateEarningID")
        public var payTemplateEarningId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("ratePerUnit")
        public var ratePerUnit: Double?
        @Named("numberOfUnits")
        public var numberOfUnits: Double?
        @Named("fixedAmount")
        public var fixedAmount: Double?
        @Named("earningsRateID")
        public var earningsRateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var name: String?

        public init(
            payTemplateEarningId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            ratePerUnit: Double? = nil,
            numberOfUnits: Double? = nil,
            fixedAmount: Double? = nil,
            earningsRateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            name: String? = nil
        ) {
            self.payTemplateEarningId = payTemplateEarningId
            self.ratePerUnit = ratePerUnit
            self.numberOfUnits = numberOfUnits
            self.fixedAmount = fixedAmount
            self.earningsRateId = earningsRateId
            self.name = name
        }
    }
}

extension XeroPayrollNZContracts.API.Employees.PayTemplates.Earnings.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroPayrollNZContracts.API.Employees.PayTemplates.Earnings.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollNZContracts.API.Employees.PayTemplates.Earnings.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroPayrollNZContracts.API.Employees.PayTemplates.Earnings.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
