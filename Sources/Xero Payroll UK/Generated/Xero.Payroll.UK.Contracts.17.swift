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
    public struct Deductions: Deductions.Interface, Sendable {
        public protocol Interface {
            func list(_ query: XeroPayrollUKContracts.API.Deductions.Request.ListQuery) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.Deductions
            func create(
                _ headers: XeroPayrollUKContracts.API.Deductions.Request.CreateHeaders,
                _ request: XeroPayrollUKContracts.API.Deductions.Request.Create
            ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.DeductionObject
            func get(deductionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.DeductionObject
        }
    }
}

extension XeroPayrollUKContracts.API.Deductions: HTTP.Interface {}

extension XeroPayrollUKContracts.API.Deductions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/Deductions"
        HTTP.Query.form(XeroPayrollUKContracts.API.Deductions.Request.ListQuery.self)
    }
}

extension XeroPayrollUKContracts.API.Deductions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "payroll.xro/2.0/Deductions"
        HTTP.Header.record(XeroPayrollUKContracts.API.Deductions.Request.CreateHeaders.self)
        HTTP.Body.json(XeroPayrollUKContracts.API.Deductions.Request.Create.self)
    }
}

extension XeroPayrollUKContracts.API.Deductions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/Deductions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroPayrollUKContracts.API.Deductions {
    public enum Request {}
}

extension XeroPayrollUKContracts.API.Deductions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?

        public init(page: Int64? = nil) {
            self.page = page
        }
    }
}

extension XeroPayrollUKContracts.API.Deductions.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollUKContracts.API.Deductions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("deductionName")
        public var deductionName: String
        @Named("liabilityAccountId")
        public var liabilityAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("deductionId")
        public var deductionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("deductionCategory")
        public var deductionCategory: XeroPayrollUKContracts.API.Deductions.Request.Create.DeductionCategory?
        @Named("currentRecord")
        public var currentRecord: Bool?
        @Named("standardAmount")
        public var standardAmount: Double?
        @Named("reducesSuperLiability")
        public var reducesSuperLiability: Bool?
        @Named("reducesTaxLiability")
        public var reducesTaxLiability: Bool?
        @Named("calculationType")
        public var calculationType: XeroPayrollUKContracts.API.Deductions.Request.Create.CalculationType?
        public var percentage: Double?
        @Named("subjectToNIC")
        public var subjectToNic: Bool?
        @Named("subjectToTax")
        public var subjectToTax: Bool?
        @Named("isReducedByBasicRate")
        public var isReducedByBasicRate: Bool?
        @Named("applyToPensionCalculations")
        public var applyToPensionCalculations: Bool?
        @Named("isCalculatingOnQualifyingEarnings")
        public var isCalculatingOnQualifyingEarnings: Bool?
        @Named("isPension")
        public var isPension: Bool?

        public init(
            deductionName: String,
            liabilityAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            deductionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            deductionCategory: XeroPayrollUKContracts.API.Deductions.Request.Create.DeductionCategory? = nil,
            currentRecord: Bool? = nil,
            standardAmount: Double? = nil,
            reducesSuperLiability: Bool? = nil,
            reducesTaxLiability: Bool? = nil,
            calculationType: XeroPayrollUKContracts.API.Deductions.Request.Create.CalculationType? = nil,
            percentage: Double? = nil,
            subjectToNic: Bool? = nil,
            subjectToTax: Bool? = nil,
            isReducedByBasicRate: Bool? = nil,
            applyToPensionCalculations: Bool? = nil,
            isCalculatingOnQualifyingEarnings: Bool? = nil,
            isPension: Bool? = nil
        ) {
            self.deductionName = deductionName
            self.liabilityAccountId = liabilityAccountId
            self.deductionId = deductionId
            self.deductionCategory = deductionCategory
            self.currentRecord = currentRecord
            self.standardAmount = standardAmount
            self.reducesSuperLiability = reducesSuperLiability
            self.reducesTaxLiability = reducesTaxLiability
            self.calculationType = calculationType
            self.percentage = percentage
            self.subjectToNic = subjectToNic
            self.subjectToTax = subjectToTax
            self.isReducedByBasicRate = isReducedByBasicRate
            self.applyToPensionCalculations = applyToPensionCalculations
            self.isCalculatingOnQualifyingEarnings = isCalculatingOnQualifyingEarnings
            self.isPension = isPension
        }
    }
}

extension XeroPayrollUKContracts.API.Deductions.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroPayrollUKContracts.API.Deductions.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollUKContracts.API.Deductions.Request.Create.DeductionCategory {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CapitalContributions": .capitalContributions
            case "ChildCareVoucher": .childCareVoucher
            case "MakingGood": .makingGood
            case "PostgraduateLoanDeductions": .postgraduateLoanDeductions
            case "PrivateUsePayments": .privateUsePayments
            case "SalarySacrifice": .salarySacrifice
            case "StakeholderPension": .stakeholderPension
            case "StakeholderPensionPostTax": .stakeholderPensionPostTax
            case "StudentLoanDeductions": .studentLoanDeductions
            case "UkOther": .ukOther
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .capitalContributions: "CapitalContributions"
        case .childCareVoucher: "ChildCareVoucher"
        case .makingGood: "MakingGood"
        case .postgraduateLoanDeductions: "PostgraduateLoanDeductions"
        case .privateUsePayments: "PrivateUsePayments"
        case .salarySacrifice: "SalarySacrifice"
        case .stakeholderPension: "StakeholderPension"
        case .stakeholderPensionPostTax: "StakeholderPensionPostTax"
        case .studentLoanDeductions: "StudentLoanDeductions"
        case .ukOther: "UkOther"
        case .other(let value): value
        }
    }
}

extension XeroPayrollUKContracts.API.Deductions.Request.Create.CalculationType {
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

extension XeroPayrollUKContracts.API.Deductions.Request.Create {
    public enum DeductionCategory: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case capitalContributions
        case childCareVoucher
        case makingGood
        case postgraduateLoanDeductions
        case privateUsePayments
        case salarySacrifice
        case stakeholderPension
        case stakeholderPensionPostTax
        case studentLoanDeductions
        case ukOther
        case other(String)
    }
}

extension XeroPayrollUKContracts.API.Deductions.Request.Create {
    public enum CalculationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedAmount
        case percentageOfGross
        case other(String)
    }
}
