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
    public struct EarningsRates: EarningsRates.Interface, Sendable {
        public protocol Interface {
            func list(_ query: XeroPayrollUKContracts.API.EarningsRates.Request.ListQuery) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EarningsRates
            func create(
                _ headers: XeroPayrollUKContracts.API.EarningsRates.Request.CreateHeaders,
                _ request: XeroPayrollUKContracts.API.EarningsRates.Request.Create
            ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EarningsRateObject
            func get(earningsRateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EarningsRateObject
        }
    }
}

extension XeroPayrollUKContracts.API.EarningsRates: HTTP.Interface {}

extension XeroPayrollUKContracts.API.EarningsRates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/EarningsRates"
        HTTP.Query.form(XeroPayrollUKContracts.API.EarningsRates.Request.ListQuery.self)
    }
}

extension XeroPayrollUKContracts.API.EarningsRates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "payroll.xro/2.0/EarningsRates"
        HTTP.Header.record(XeroPayrollUKContracts.API.EarningsRates.Request.CreateHeaders.self)
        HTTP.Body.json(XeroPayrollUKContracts.API.EarningsRates.Request.Create.self)
    }
}

extension XeroPayrollUKContracts.API.EarningsRates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/EarningsRates"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroPayrollUKContracts.API.EarningsRates {
    public enum Request {}
}

extension XeroPayrollUKContracts.API.EarningsRates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?

        public init(page: Int64? = nil) {
            self.page = page
        }
    }
}

extension XeroPayrollUKContracts.API.EarningsRates.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollUKContracts.API.EarningsRates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("earningsType")
        public var earningsType: XeroPayrollUKContracts.API.EarningsRates.Request.Create.EarningsType
        @Named("rateType")
        public var rateType: XeroPayrollUKContracts.API.EarningsRates.Request.Create.RateType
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
            earningsType: XeroPayrollUKContracts.API.EarningsRates.Request.Create.EarningsType,
            rateType: XeroPayrollUKContracts.API.EarningsRates.Request.Create.RateType,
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

extension XeroPayrollUKContracts.API.EarningsRates.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroPayrollUKContracts.API.EarningsRates.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollUKContracts.API.EarningsRates.Request.Create.EarningsType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Allowance": .allowance
            case "BackPay": .backPay
            case "Bonus": .bonus
            case "Commission": .commission
            case "LumpSum": .lumpSum
            case "OtherEarnings": .otherEarnings
            case "OvertimeEarnings": .overtimeEarnings
            case "RegularEarnings": .regularEarnings
            case "StatutoryAdoptionPay": .statutoryAdoptionPay
            case "StatutoryAdoptionPayNonPensionable": .statutoryAdoptionPayNonPensionable
            case "StatutoryBereavementPay": .statutoryBereavementPay
            case "StatutoryMaternityPay": .statutoryMaternityPay
            case "StatutoryMaternityPayNonPensionable": .statutoryMaternityPayNonPensionable
            case "StatutoryPaternityPay": .statutoryPaternityPay
            case "StatutoryPaternityPayNonPensionable": .statutoryPaternityPayNonPensionable
            case "StatutoryParentalBereavementPayNonPensionable": .statutoryParentalBereavementPayNonPensionable
            case "StatutorySharedParentalPay": .statutorySharedParentalPay
            case "StatutorySharedParentalPayNonPensionable": .statutorySharedParentalPayNonPensionable
            case "StatutorySickPay": .statutorySickPay
            case "StatutorySickPayNonPensionable": .statutorySickPayNonPensionable
            case "TipsNonDirect": .tipsNonDirect
            case "TipsDirect": .tipsDirect
            case "TerminationPay": .terminationPay
            case "StatutoryNeonatalCarePay": .statutoryNeonatalCarePay
            case "StatutoryNeonatalCarePayNonPensionable": .statutoryNeonatalCarePayNonPensionable
            case "StatutoryBereavementPayNorthernIreland": .statutoryBereavementPayNorthernIreland
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allowance: "Allowance"
        case .backPay: "BackPay"
        case .bonus: "Bonus"
        case .commission: "Commission"
        case .lumpSum: "LumpSum"
        case .otherEarnings: "OtherEarnings"
        case .overtimeEarnings: "OvertimeEarnings"
        case .regularEarnings: "RegularEarnings"
        case .statutoryAdoptionPay: "StatutoryAdoptionPay"
        case .statutoryAdoptionPayNonPensionable: "StatutoryAdoptionPayNonPensionable"
        case .statutoryBereavementPay: "StatutoryBereavementPay"
        case .statutoryMaternityPay: "StatutoryMaternityPay"
        case .statutoryMaternityPayNonPensionable: "StatutoryMaternityPayNonPensionable"
        case .statutoryPaternityPay: "StatutoryPaternityPay"
        case .statutoryPaternityPayNonPensionable: "StatutoryPaternityPayNonPensionable"
        case .statutoryParentalBereavementPayNonPensionable: "StatutoryParentalBereavementPayNonPensionable"
        case .statutorySharedParentalPay: "StatutorySharedParentalPay"
        case .statutorySharedParentalPayNonPensionable: "StatutorySharedParentalPayNonPensionable"
        case .statutorySickPay: "StatutorySickPay"
        case .statutorySickPayNonPensionable: "StatutorySickPayNonPensionable"
        case .tipsNonDirect: "TipsNonDirect"
        case .tipsDirect: "TipsDirect"
        case .terminationPay: "TerminationPay"
        case .statutoryNeonatalCarePay: "StatutoryNeonatalCarePay"
        case .statutoryNeonatalCarePayNonPensionable: "StatutoryNeonatalCarePayNonPensionable"
        case .statutoryBereavementPayNorthernIreland: "StatutoryBereavementPayNorthernIreland"
        case .other(let value): value
        }
    }
}

extension XeroPayrollUKContracts.API.EarningsRates.Request.Create.RateType {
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

extension XeroPayrollUKContracts.API.EarningsRates.Request.Create {
    public enum EarningsType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowance
        case backPay
        case bonus
        case commission
        case lumpSum
        case otherEarnings
        case overtimeEarnings
        case regularEarnings
        case statutoryAdoptionPay
        case statutoryAdoptionPayNonPensionable
        case statutoryBereavementPay
        case statutoryMaternityPay
        case statutoryMaternityPayNonPensionable
        case statutoryPaternityPay
        case statutoryPaternityPayNonPensionable
        case statutoryParentalBereavementPayNonPensionable
        case statutorySharedParentalPay
        case statutorySharedParentalPayNonPensionable
        case statutorySickPay
        case statutorySickPayNonPensionable
        case tipsNonDirect
        case tipsDirect
        case terminationPay
        case statutoryNeonatalCarePay
        case statutoryNeonatalCarePayNonPensionable
        case statutoryBereavementPayNorthernIreland
        case other(String)
    }
}

extension XeroPayrollUKContracts.API.EarningsRates.Request.Create {
    public enum RateType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ratePerUnit
        case multipleOfOrdinaryEarningsRate
        case fixedAmount
        case other(String)
    }
}
