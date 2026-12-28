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
    public struct EarningsRates: EarningsRates.Interface, Sendable {
        public protocol Interface {
            func list(_ query: XeroPayrollNZContracts.API.EarningsRates.Request.ListQuery) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EarningsRates
            func create(
                _ headers: XeroPayrollNZContracts.API.EarningsRates.Request.CreateHeaders,
                _ request: XeroPayrollNZContracts.API.EarningsRates.Request.Create
            ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EarningsRateObject
            func get(earningsRateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EarningsRateObject
        }
    }
}

extension XeroPayrollNZContracts.API.EarningsRates: HTTP.Interface {}

extension XeroPayrollNZContracts.API.EarningsRates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/EarningsRates"
        HTTP.Query.form(XeroPayrollNZContracts.API.EarningsRates.Request.ListQuery.self)
    }
}

extension XeroPayrollNZContracts.API.EarningsRates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "payroll.xro/2.0/EarningsRates"
        HTTP.Header.record(XeroPayrollNZContracts.API.EarningsRates.Request.CreateHeaders.self)
        HTTP.Body.json(XeroPayrollNZContracts.API.EarningsRates.Request.Create.self)
    }
}

extension XeroPayrollNZContracts.API.EarningsRates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/EarningsRates"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroPayrollNZContracts.API.EarningsRates {
    public enum Request {}
}

extension XeroPayrollNZContracts.API.EarningsRates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?

        public init(page: Int64? = nil) {
            self.page = page
        }
    }
}

extension XeroPayrollNZContracts.API.EarningsRates.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollNZContracts.API.EarningsRates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("earningsType")
        public var earningsType: XeroPayrollNZContracts.API.EarningsRates.Request.Create.EarningsType
        @Named("rateType")
        public var rateType: XeroPayrollNZContracts.API.EarningsRates.Request.Create.RateType
        @Named("typeOfUnits")
        public var typeOfUnits: String
        @Named("expenseAccountID")
        public var expenseAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("earningsRateID")
        public var earningsRateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("currentRecord")
        public var currentRecord: Bool?
        @Named("ratePerUnit")
        public var ratePerUnit: Double?
        @Named("multipleOfOrdinaryEarningsRate")
        public var multipleOfOrdinaryEarningsRate: Double?
        @Named("fixedAmount")
        public var fixedAmount: Double?

        public init(
            name: String,
            earningsType: XeroPayrollNZContracts.API.EarningsRates.Request.Create.EarningsType,
            rateType: XeroPayrollNZContracts.API.EarningsRates.Request.Create.RateType,
            typeOfUnits: String,
            expenseAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            earningsRateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            currentRecord: Bool? = nil,
            ratePerUnit: Double? = nil,
            multipleOfOrdinaryEarningsRate: Double? = nil,
            fixedAmount: Double? = nil
        ) {
            self.name = name
            self.earningsType = earningsType
            self.rateType = rateType
            self.typeOfUnits = typeOfUnits
            self.expenseAccountId = expenseAccountId
            self.earningsRateId = earningsRateId
            self.currentRecord = currentRecord
            self.ratePerUnit = ratePerUnit
            self.multipleOfOrdinaryEarningsRate = multipleOfOrdinaryEarningsRate
            self.fixedAmount = fixedAmount
        }
    }
}

extension XeroPayrollNZContracts.API.EarningsRates.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroPayrollNZContracts.API.EarningsRates.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollNZContracts.API.EarningsRates.Request.Create.EarningsType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Allowance": .allowance
            case "Backpay": .backpay
            case "Bonus": .bonus
            case "Commission": .commission
            case "DiscretionaryPayments": .discretionaryPayments
            case "HolidayPay": .holidayPay
            case "LumpSum": .lumpSum
            case "OtherEarnings": .otherEarnings
            case "OtherGrossEarnings": .otherGrossEarnings
            case "OvertimeEarnings": .overtimeEarnings
            case "RegularEarnings": .regularEarnings
            case "SalarySacrificeForKiwiSaver": .salarySacrificeForKiwiSaver
            case "Tips(Direct)": .tipsDirect
            case "Tips(Non-Direct)": .tipsNonDirect
            case "WithholdingIncome": .withholdingIncome
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allowance: "Allowance"
        case .backpay: "Backpay"
        case .bonus: "Bonus"
        case .commission: "Commission"
        case .discretionaryPayments: "DiscretionaryPayments"
        case .holidayPay: "HolidayPay"
        case .lumpSum: "LumpSum"
        case .otherEarnings: "OtherEarnings"
        case .otherGrossEarnings: "OtherGrossEarnings"
        case .overtimeEarnings: "OvertimeEarnings"
        case .regularEarnings: "RegularEarnings"
        case .salarySacrificeForKiwiSaver: "SalarySacrificeForKiwiSaver"
        case .tipsDirect: "Tips(Direct)"
        case .tipsNonDirect: "Tips(Non-Direct)"
        case .withholdingIncome: "WithholdingIncome"
        case .other(let value): value
        }
    }
}

extension XeroPayrollNZContracts.API.EarningsRates.Request.Create.RateType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RatePerUnit": .ratePerUnit
            case "MultipleOfOrdinaryEarningsRate": .multipleOfOrdinaryEarningsRate
            case "FixedAmount": .fixedAmount
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ratePerUnit: "RatePerUnit"
        case .multipleOfOrdinaryEarningsRate: "MultipleOfOrdinaryEarningsRate"
        case .fixedAmount: "FixedAmount"
        case .other(let value): value
        }
    }
}

extension XeroPayrollNZContracts.API.EarningsRates.Request.Create {
    public enum EarningsType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowance
        case backpay
        case bonus
        case commission
        case discretionaryPayments
        case holidayPay
        case lumpSum
        case otherEarnings
        case otherGrossEarnings
        case overtimeEarnings
        case regularEarnings
        case salarySacrificeForKiwiSaver
        case tipsDirect
        case tipsNonDirect
        case withholdingIncome
        case other(String)
    }
}

extension XeroPayrollNZContracts.API.EarningsRates.Request.Create {
    public enum RateType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ratePerUnit
        case multipleOfOrdinaryEarningsRate
        case fixedAmount
        case other(String)
    }
}
