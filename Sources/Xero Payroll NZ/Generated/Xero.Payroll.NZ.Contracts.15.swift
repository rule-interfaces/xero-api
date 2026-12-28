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
    public struct Superannuations: Superannuations.Interface, Sendable {
        public protocol Interface {
            func list(_ query: XeroPayrollNZContracts.API.Superannuations.Request.ListQuery) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.Superannuations
            func create(
                _ headers: XeroPayrollNZContracts.API.Superannuations.Request.CreateHeaders,
                _ request: XeroPayrollNZContracts.API.Superannuations.Request.Create
            ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.SuperannuationObject
            func get(superannuationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.SuperannuationObject
        }
    }
}

extension XeroPayrollNZContracts.API.Superannuations: HTTP.Interface {}

extension XeroPayrollNZContracts.API.Superannuations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/Superannuations"
        HTTP.Query.form(XeroPayrollNZContracts.API.Superannuations.Request.ListQuery.self)
    }
}

extension XeroPayrollNZContracts.API.Superannuations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "payroll.xro/2.0/Superannuations"
        HTTP.Header.record(XeroPayrollNZContracts.API.Superannuations.Request.CreateHeaders.self)
        HTTP.Body.json(XeroPayrollNZContracts.API.Superannuations.Request.Create.self)
    }
}

extension XeroPayrollNZContracts.API.Superannuations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/Superannuations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroPayrollNZContracts.API.Superannuations {
    public enum Request {}
}

extension XeroPayrollNZContracts.API.Superannuations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?

        public init(page: Int64? = nil) {
            self.page = page
        }
    }
}

extension XeroPayrollNZContracts.API.Superannuations.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollNZContracts.API.Superannuations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var category: XeroPayrollNZContracts.API.Superannuations.Request.Create.Category
        @Named("liabilityAccountId")
        public var liabilityAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("expenseAccountId")
        public var expenseAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("calculationTypeNZ")
        public var calculationTypeNz: XeroPayrollNZContracts.API.Superannuations.Request.Create.CalculationTypeNZ?
        @Named("standardAmount")
        public var standardAmount: Double?
        public var percentage: Double?
        @Named("companyMax")
        public var companyMax: Double?
        @Named("currentRecord")
        public var currentRecord: Bool?

        public init(
            name: String,
            category: XeroPayrollNZContracts.API.Superannuations.Request.Create.Category,
            liabilityAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            expenseAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            calculationTypeNz: XeroPayrollNZContracts.API.Superannuations.Request.Create.CalculationTypeNZ? = nil,
            standardAmount: Double? = nil,
            percentage: Double? = nil,
            companyMax: Double? = nil,
            currentRecord: Bool? = nil
        ) {
            self.name = name
            self.category = category
            self.liabilityAccountId = liabilityAccountId
            self.expenseAccountId = expenseAccountId
            self.id = id
            self.calculationTypeNz = calculationTypeNz
            self.standardAmount = standardAmount
            self.percentage = percentage
            self.companyMax = companyMax
            self.currentRecord = currentRecord
        }
    }
}

extension XeroPayrollNZContracts.API.Superannuations.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroPayrollNZContracts.API.Superannuations.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollNZContracts.API.Superannuations.Request.Create.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "KiwiSaver": .kiwiSaver
            case "ComplyingFund": .complyingFund
            case "Other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .kiwiSaver: "KiwiSaver"
        case .complyingFund: "ComplyingFund"
        case .other: "Other"
        case .otherValue(let value): value
        }
    }
}

extension XeroPayrollNZContracts.API.Superannuations.Request.Create.CalculationTypeNZ {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FixedAmount": .fixedAmount
            case "PercentageOfTaxableEarnings": .percentageOfTaxableEarnings
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fixedAmount: "FixedAmount"
        case .percentageOfTaxableEarnings: "PercentageOfTaxableEarnings"
        case .other(let value): value
        }
    }
}

extension XeroPayrollNZContracts.API.Superannuations.Request.Create {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case kiwiSaver
        case complyingFund
        case other
        case otherValue(String)
    }
}

extension XeroPayrollNZContracts.API.Superannuations.Request.Create {
    public enum CalculationTypeNZ: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedAmount
        case percentageOfTaxableEarnings
        case other(String)
    }
}
