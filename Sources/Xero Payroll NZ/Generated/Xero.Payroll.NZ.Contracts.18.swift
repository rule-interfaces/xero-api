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
    public struct Reimbursements: Reimbursements.Interface, Sendable {
        public protocol Interface {
            func list(_ query: XeroPayrollNZContracts.API.Reimbursements.Request.ListQuery) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.Reimbursements
            func create(
                _ headers: XeroPayrollNZContracts.API.Reimbursements.Request.CreateHeaders,
                _ request: XeroPayrollNZContracts.API.Reimbursements.Request.Create
            ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.ReimbursementObject
            func get(reimbursementId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.ReimbursementObject
        }
    }
}

extension XeroPayrollNZContracts.API.Reimbursements: HTTP.Interface {}

extension XeroPayrollNZContracts.API.Reimbursements.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/Reimbursements"
        HTTP.Query.form(XeroPayrollNZContracts.API.Reimbursements.Request.ListQuery.self)
    }
}

extension XeroPayrollNZContracts.API.Reimbursements.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "payroll.xro/2.0/Reimbursements"
        HTTP.Header.record(XeroPayrollNZContracts.API.Reimbursements.Request.CreateHeaders.self)
        HTTP.Body.json(XeroPayrollNZContracts.API.Reimbursements.Request.Create.self)
    }
}

extension XeroPayrollNZContracts.API.Reimbursements.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/Reimbursements"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroPayrollNZContracts.API.Reimbursements {
    public enum Request {}
}

extension XeroPayrollNZContracts.API.Reimbursements.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?

        public init(page: Int64? = nil) {
            self.page = page
        }
    }
}

extension XeroPayrollNZContracts.API.Reimbursements.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollNZContracts.API.Reimbursements.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("accountID")
        public var accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("reimbursementID")
        public var reimbursementId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("currentRecord")
        public var currentRecord: Bool?
        @Named("reimbursementCategory")
        public var reimbursementCategory: XeroPayrollNZContracts.API.Reimbursements.Request.Create.ReimbursementCategory?
        @Named("calculationType")
        public var calculationType: XeroPayrollNZContracts.API.Reimbursements.Request.Create.CalculationType?
        @Named("standardAmount")
        public var standardAmount: String?
        @Named("standardTypeOfUnits")
        public var standardTypeOfUnits: XeroPayrollNZContracts.API.Reimbursements.Request.Create.StandardTypeOfUnits?
        @Named("standardRatePerUnit")
        public var standardRatePerUnit: Double?

        public init(
            name: String,
            accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            reimbursementId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            currentRecord: Bool? = nil,
            reimbursementCategory: XeroPayrollNZContracts.API.Reimbursements.Request.Create.ReimbursementCategory? = nil,
            calculationType: XeroPayrollNZContracts.API.Reimbursements.Request.Create.CalculationType? = nil,
            standardAmount: String? = nil,
            standardTypeOfUnits: XeroPayrollNZContracts.API.Reimbursements.Request.Create.StandardTypeOfUnits? = nil,
            standardRatePerUnit: Double? = nil
        ) {
            self.name = name
            self.accountId = accountId
            self.reimbursementId = reimbursementId
            self.currentRecord = currentRecord
            self.reimbursementCategory = reimbursementCategory
            self.calculationType = calculationType
            self.standardAmount = standardAmount
            self.standardTypeOfUnits = standardTypeOfUnits
            self.standardRatePerUnit = standardRatePerUnit
        }
    }
}

extension XeroPayrollNZContracts.API.Reimbursements.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroPayrollNZContracts.API.Reimbursements.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollNZContracts.API.Reimbursements.Request.Create.ReimbursementCategory {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GST": .gst
            case "NoGST": .noGst
            case "GSTInclusive": .gstInclusive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gst: "GST"
        case .noGst: "NoGST"
        case .gstInclusive: "GSTInclusive"
        case .other(let value): value
        }
    }
}

extension XeroPayrollNZContracts.API.Reimbursements.Request.Create.CalculationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Unknown": .unknown
            case "FixedAmount": .fixedAmount
            case "RatePerUnit": .ratePerUnit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknown: "Unknown"
        case .fixedAmount: "FixedAmount"
        case .ratePerUnit: "RatePerUnit"
        case .other(let value): value
        }
    }
}

extension XeroPayrollNZContracts.API.Reimbursements.Request.Create.StandardTypeOfUnits {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Hours": .hours
            case "km": .km
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hours: "Hours"
        case .km: "km"
        case .other(let value): value
        }
    }
}

extension XeroPayrollNZContracts.API.Reimbursements.Request.Create {
    public enum ReimbursementCategory: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gst
        case noGst
        case gstInclusive
        case other(String)
    }
}

extension XeroPayrollNZContracts.API.Reimbursements.Request.Create {
    public enum CalculationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case fixedAmount
        case ratePerUnit
        case other(String)
    }
}

extension XeroPayrollNZContracts.API.Reimbursements.Request.Create {
    public enum StandardTypeOfUnits: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hours
        case km
        case other(String)
    }
}
