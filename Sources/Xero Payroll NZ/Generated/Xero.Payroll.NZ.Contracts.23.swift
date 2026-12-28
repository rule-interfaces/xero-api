public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Xero_Payroll_NZ_Types

extension XeroPayrollNZContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PaySlips: PaySlips.Interface, Sendable {
        public protocol Interface {
            func list(_ query: XeroPayrollNZContracts.API.PaySlips.Request.ListQuery) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.PaySlips
            func get(paySlipId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.PaySlipObject
            func update(
                paySlipId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroPayrollNZContracts.API.PaySlips.Request.UpdateHeaders,
                _ request: XeroPayrollNZContracts.API.PaySlips.Request.Update
            ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.PaySlipObject
        }
    }
}

extension XeroPayrollNZContracts.API.PaySlips: HTTP.Interface {}

extension XeroPayrollNZContracts.API.PaySlips.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/PaySlips"
        HTTP.Query.form(XeroPayrollNZContracts.API.PaySlips.Request.ListQuery.self)
    }
}

extension XeroPayrollNZContracts.API.PaySlips.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/PaySlips"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroPayrollNZContracts.API.PaySlips.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "payroll.xro/2.0/PaySlips"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Header.record(XeroPayrollNZContracts.API.PaySlips.Request.UpdateHeaders.self)
        HTTP.Body.json(XeroPayrollNZContracts.API.PaySlips.Request.Update.self)
    }
}

extension XeroPayrollNZContracts.API.PaySlips {
    public enum Request {}
}

extension XeroPayrollNZContracts.API.PaySlips.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("PayRunID")
        public var payRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var page: Int64?

        public init(payRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, page: Int64? = nil) {
            self.payRunId = payRunId
            self.page = page
        }
    }
}

extension XeroPayrollNZContracts.API.PaySlips.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollNZContracts.API.PaySlips.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("paySlipID")
        public var paySlipId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("employeeID")
        public var employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("payRunID")
        public var payRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("lastEdited")
        public var lastEdited: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("firstName")
        public var firstName: String?
        @Named("lastName")
        public var lastName: String?
        @Named("totalEarnings")
        public var totalEarnings: Double?
        @Named("grossEarnings")
        public var grossEarnings: Double?
        @Named("totalPay")
        public var totalPay: Double?
        @Named("totalEmployerTaxes")
        public var totalEmployerTaxes: Double?
        @Named("totalEmployeeTaxes")
        public var totalEmployeeTaxes: Double?
        @Named("totalDeductions")
        public var totalDeductions: Double?
        @Named("totalReimbursements")
        public var totalReimbursements: Double?
        @Named("totalStatutoryDeductions")
        public var totalStatutoryDeductions: Double?
        @Named("totalSuperannuation")
        public var totalSuperannuation: Double?
        @Named("bacsHash")
        public var bacsHash: String?
        @Named("paymentMethod")
        public var paymentMethod: XeroPayrollNZContracts.API.PaySlips.Request.Update.PaymentMethod?
        @Named("earningsLines")
        public var earningsLines: [Xero.Payroll.NZ.EarningsLine]?
        @Named("leaveEarningsLines")
        public var leaveEarningsLines: [Xero.Payroll.NZ.LeaveEarningsLine]?
        @Named("timesheetEarningsLines")
        public var timesheetEarningsLines: [Xero.Payroll.NZ.TimesheetEarningsLine]?
        @Named("deductionLines")
        public var deductionLines: [Xero.Payroll.NZ.DeductionLine]?
        @Named("reimbursementLines")
        public var reimbursementLines: [Xero.Payroll.NZ.ReimbursementLine]?
        @Named("leaveAccrualLines")
        public var leaveAccrualLines: [Xero.Payroll.NZ.LeaveAccrualLine]?
        @Named("superannuationLines")
        public var superannuationLines: [Xero.Payroll.NZ.SuperannuationLine]?
        @Named("paymentLines")
        public var paymentLines: [Xero.Payroll.NZ.PaymentLine]?
        @Named("employeeTaxLines")
        public var employeeTaxLines: [Xero.Payroll.NZ.TaxLine]?
        @Named("employerTaxLines")
        public var employerTaxLines: [Xero.Payroll.NZ.TaxLine]?
        @Named("statutoryDeductionLines")
        public var statutoryDeductionLines: [Xero.Payroll.NZ.StatutoryDeductionLine]?
        @Named("taxSettings")
        public var taxSettings: Xero.Payroll.NZ.TaxSettings?
        @Named("grossEarningsHistory")
        public var grossEarningsHistory: Xero.Payroll.NZ.GrossEarningsHistory?

        public init(
            paySlipId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            payRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            lastEdited: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            totalEarnings: Double? = nil,
            grossEarnings: Double? = nil,
            totalPay: Double? = nil,
            totalEmployerTaxes: Double? = nil,
            totalEmployeeTaxes: Double? = nil,
            totalDeductions: Double? = nil,
            totalReimbursements: Double? = nil,
            totalStatutoryDeductions: Double? = nil,
            totalSuperannuation: Double? = nil,
            bacsHash: String? = nil,
            paymentMethod: XeroPayrollNZContracts.API.PaySlips.Request.Update.PaymentMethod? = nil,
            earningsLines: [Xero.Payroll.NZ.EarningsLine]? = nil,
            leaveEarningsLines: [Xero.Payroll.NZ.LeaveEarningsLine]? = nil,
            timesheetEarningsLines: [Xero.Payroll.NZ.TimesheetEarningsLine]? = nil,
            deductionLines: [Xero.Payroll.NZ.DeductionLine]? = nil,
            reimbursementLines: [Xero.Payroll.NZ.ReimbursementLine]? = nil,
            leaveAccrualLines: [Xero.Payroll.NZ.LeaveAccrualLine]? = nil,
            superannuationLines: [Xero.Payroll.NZ.SuperannuationLine]? = nil,
            paymentLines: [Xero.Payroll.NZ.PaymentLine]? = nil,
            employeeTaxLines: [Xero.Payroll.NZ.TaxLine]? = nil,
            employerTaxLines: [Xero.Payroll.NZ.TaxLine]? = nil,
            statutoryDeductionLines: [Xero.Payroll.NZ.StatutoryDeductionLine]? = nil,
            taxSettings: Xero.Payroll.NZ.TaxSettings? = nil,
            grossEarningsHistory: Xero.Payroll.NZ.GrossEarningsHistory? = nil
        ) {
            self.paySlipId = paySlipId
            self.employeeId = employeeId
            self.payRunId = payRunId
            self.lastEdited = lastEdited
            self.firstName = firstName
            self.lastName = lastName
            self.totalEarnings = totalEarnings
            self.grossEarnings = grossEarnings
            self.totalPay = totalPay
            self.totalEmployerTaxes = totalEmployerTaxes
            self.totalEmployeeTaxes = totalEmployeeTaxes
            self.totalDeductions = totalDeductions
            self.totalReimbursements = totalReimbursements
            self.totalStatutoryDeductions = totalStatutoryDeductions
            self.totalSuperannuation = totalSuperannuation
            self.bacsHash = bacsHash
            self.paymentMethod = paymentMethod
            self.earningsLines = earningsLines
            self.leaveEarningsLines = leaveEarningsLines
            self.timesheetEarningsLines = timesheetEarningsLines
            self.deductionLines = deductionLines
            self.reimbursementLines = reimbursementLines
            self.leaveAccrualLines = leaveAccrualLines
            self.superannuationLines = superannuationLines
            self.paymentLines = paymentLines
            self.employeeTaxLines = employeeTaxLines
            self.employerTaxLines = employerTaxLines
            self.statutoryDeductionLines = statutoryDeductionLines
            self.taxSettings = taxSettings
            self.grossEarningsHistory = grossEarningsHistory
        }
    }
}

extension XeroPayrollNZContracts.API.PaySlips.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroPayrollNZContracts.API.PaySlips.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollNZContracts.API.PaySlips.Request.Update.PaymentMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Cheque": .cheque
            case "Electronically": .electronically
            case "Manual": .manual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cheque: "Cheque"
        case .electronically: "Electronically"
        case .manual: "Manual"
        case .other(let value): value
        }
    }
}

extension XeroPayrollNZContracts.API.PaySlips.Request.Update {
    public enum PaymentMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cheque
        case electronically
        case manual
        case other(String)
    }
}
