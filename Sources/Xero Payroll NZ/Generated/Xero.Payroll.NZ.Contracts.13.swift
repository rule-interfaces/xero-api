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

extension XeroPayrollNZContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deductions: Deductions.Interface, Sendable {
        public protocol Interface {
            func list(_ query: XeroPayrollNZContracts.API.Deductions.Request.ListQuery) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.Deductions
            func create(
                _ headers: XeroPayrollNZContracts.API.Deductions.Request.CreateHeaders,
                _ request: XeroPayrollNZContracts.API.Deductions.Request.Create
            ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.DeductionObject
            func get(deductionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.DeductionObject
        }
    }
}

extension XeroPayrollNZContracts.API.Deductions: HTTP.Interface {}

extension XeroPayrollNZContracts.API.Deductions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/Deductions"
        HTTP.Query.form(XeroPayrollNZContracts.API.Deductions.Request.ListQuery.self)
    }
}

extension XeroPayrollNZContracts.API.Deductions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "payroll.xro/2.0/Deductions"
        HTTP.Header.record(XeroPayrollNZContracts.API.Deductions.Request.CreateHeaders.self)
        HTTP.Body.json(XeroPayrollNZContracts.API.Deductions.Request.Create.self)
    }
}

extension XeroPayrollNZContracts.API.Deductions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/Deductions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroPayrollNZContracts.API.Deductions {
    public enum Request {}
}

extension XeroPayrollNZContracts.API.Deductions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?

        public init(page: Int64? = nil) {
            self.page = page
        }
    }
}

extension XeroPayrollNZContracts.API.Deductions.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollNZContracts.API.Deductions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("deductionName")
        public var deductionName: String
        @Named("deductionCategory")
        public var deductionCategory: XeroPayrollNZContracts.API.Deductions.Request.Create.DeductionCategory
        @Named("liabilityAccountId")
        public var liabilityAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("deductionId")
        public var deductionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("currentRecord")
        public var currentRecord: Bool?
        @Named("standardAmount")
        public var standardAmount: Double?

        public init(
            deductionName: String,
            deductionCategory: XeroPayrollNZContracts.API.Deductions.Request.Create.DeductionCategory,
            liabilityAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            deductionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            currentRecord: Bool? = nil,
            standardAmount: Double? = nil
        ) {
            self.deductionName = deductionName
            self.deductionCategory = deductionCategory
            self.liabilityAccountId = liabilityAccountId
            self.deductionId = deductionId
            self.currentRecord = currentRecord
            self.standardAmount = standardAmount
        }
    }
}

extension XeroPayrollNZContracts.API.Deductions.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroPayrollNZContracts.API.Deductions.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollNZContracts.API.Deductions.Request.Create.DeductionCategory {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PayrollGiving": .payrollGiving
            case "KiwiSaverVoluntaryContributions": .kiwiSaverVoluntaryContributions
            case "Superannuation": .superannuation
            case "NzOther": .nzOther
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .payrollGiving: "PayrollGiving"
        case .kiwiSaverVoluntaryContributions: "KiwiSaverVoluntaryContributions"
        case .superannuation: "Superannuation"
        case .nzOther: "NzOther"
        case .other(let value): value
        }
    }
}

extension XeroPayrollNZContracts.API.Deductions.Request.Create {
    public enum DeductionCategory: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case payrollGiving
        case kiwiSaverVoluntaryContributions
        case superannuation
        case nzOther
        case other(String)
    }
}
