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

extension XeroPayrollUKContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Benefits: Benefits.Interface, Sendable {
        public protocol Interface {
            func list(_ query: XeroPayrollUKContracts.API.Benefits.Request.ListQuery) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.Benefits
            func create(
                _ headers: XeroPayrollUKContracts.API.Benefits.Request.CreateHeaders,
                _ request: XeroPayrollUKContracts.API.Benefits.Request.Create
            ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.BenefitObject
            func get(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.BenefitObject
        }
    }
}

extension XeroPayrollUKContracts.API.Benefits: HTTP.Interface {}

extension XeroPayrollUKContracts.API.Benefits.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/Benefits"
        HTTP.Query.form(XeroPayrollUKContracts.API.Benefits.Request.ListQuery.self)
    }
}

extension XeroPayrollUKContracts.API.Benefits.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "payroll.xro/2.0/Benefits"
        HTTP.Header.record(XeroPayrollUKContracts.API.Benefits.Request.CreateHeaders.self)
        HTTP.Body.json(XeroPayrollUKContracts.API.Benefits.Request.Create.self)
    }
}

extension XeroPayrollUKContracts.API.Benefits.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/Benefits"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroPayrollUKContracts.API.Benefits {
    public enum Request {}
}

extension XeroPayrollUKContracts.API.Benefits.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?

        public init(page: Int64? = nil) {
            self.page = page
        }
    }
}

extension XeroPayrollUKContracts.API.Benefits.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollUKContracts.API.Benefits.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var category: XeroPayrollUKContracts.API.Benefits.Request.Create.Category
        @Named("liabilityAccountId")
        public var liabilityAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("expenseAccountId")
        public var expenseAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var percentage: Double
        @Named("calculationType")
        public var calculationType: XeroPayrollUKContracts.API.Benefits.Request.Create.CalculationType
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("standardAmount")
        public var standardAmount: Double?
        @Named("currentRecord")
        public var currentRecord: Bool?
        @Named("subjectToNIC")
        public var subjectToNic: Bool?
        @Named("subjectToPension")
        public var subjectToPension: Bool?
        @Named("subjectToTax")
        public var subjectToTax: Bool?
        @Named("isCalculatingOnQualifyingEarnings")
        public var isCalculatingOnQualifyingEarnings: Bool?
        @Named("showBalanceToEmployee")
        public var showBalanceToEmployee: Bool?

        public init(
            name: String,
            category: XeroPayrollUKContracts.API.Benefits.Request.Create.Category,
            liabilityAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            expenseAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            percentage: Double,
            calculationType: XeroPayrollUKContracts.API.Benefits.Request.Create.CalculationType,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            standardAmount: Double? = nil,
            currentRecord: Bool? = nil,
            subjectToNic: Bool? = nil,
            subjectToPension: Bool? = nil,
            subjectToTax: Bool? = nil,
            isCalculatingOnQualifyingEarnings: Bool? = nil,
            showBalanceToEmployee: Bool? = nil
        ) {
            self.name = name
            self.category = category
            self.liabilityAccountId = liabilityAccountId
            self.expenseAccountId = expenseAccountId
            self.percentage = percentage
            self.calculationType = calculationType
            self.id = id
            self.standardAmount = standardAmount
            self.currentRecord = currentRecord
            self.subjectToNic = subjectToNic
            self.subjectToPension = subjectToPension
            self.subjectToTax = subjectToTax
            self.isCalculatingOnQualifyingEarnings = isCalculatingOnQualifyingEarnings
            self.showBalanceToEmployee = showBalanceToEmployee
        }
    }
}

extension XeroPayrollUKContracts.API.Benefits.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroPayrollUKContracts.API.Benefits.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollUKContracts.API.Benefits.Request.Create.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "StakeholderPension": .stakeholderPension
            case "Other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stakeholderPension: "StakeholderPension"
        case .other: "Other"
        case .otherValue(let value): value
        }
    }
}

extension XeroPayrollUKContracts.API.Benefits.Request.Create.CalculationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FixedAmount": .fixedAmount
            case "PercentageOfGross": .percentageOfGross
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fixedAmount: "FixedAmount"
        case .percentageOfGross: "PercentageOfGross"
        case .other(let value): value
        }
    }
}

extension XeroPayrollUKContracts.API.Benefits.Request.Create {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stakeholderPension
        case other
        case otherValue(String)
    }
}

extension XeroPayrollUKContracts.API.Benefits.Request.Create {
    public enum CalculationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedAmount
        case percentageOfGross
        case other(String)
    }
}
