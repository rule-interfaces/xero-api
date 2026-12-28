public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.AU {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayRun: Hashable, Sendable, JSON.Coded {
        @Named("PayrollCalendarID")
        public var payrollCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("PayRunID")
        public var payRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("PayRunPeriodStartDate")
        public var payRunPeriodStartDate: String?
        @Named("PayRunPeriodEndDate")
        public var payRunPeriodEndDate: String?
        @Named("PayRunStatus")
        public var payRunStatus: Xero.Payroll.AU.PayRun.PayRunStatus?
        @Named("PaymentDate")
        public var paymentDate: String?
        @Named("PayslipMessage")
        public var payslipMessage: String?
        @Named("UpdatedDateUTC")
        public var updatedDateUtc: String?
        @Named("Payslips")
        public var payslips: [Xero.Payroll.AU.PayslipSummary]?
        @Named("Wages")
        public var wages: Double?
        @Named("Deductions")
        public var deductions: Double?
        @Named("Tax")
        public var tax: Double?
        @Named("Super")
        public var `super`: Double?
        @Named("Reimbursement")
        public var reimbursement: Double?
        @Named("NetPay")
        public var netPay: Double?
        @Named("ValidationErrors")
        public var validationErrors: [Xero.Payroll.AU.ValidationError]?

        public init(
            payrollCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            payRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            payRunPeriodStartDate: String? = nil,
            payRunPeriodEndDate: String? = nil,
            payRunStatus: Xero.Payroll.AU.PayRun.PayRunStatus? = nil,
            paymentDate: String? = nil,
            payslipMessage: String? = nil,
            updatedDateUtc: String? = nil,
            payslips: [Xero.Payroll.AU.PayslipSummary]? = nil,
            wages: Double? = nil,
            deductions: Double? = nil,
            tax: Double? = nil,
            super: Double? = nil,
            reimbursement: Double? = nil,
            netPay: Double? = nil,
            validationErrors: [Xero.Payroll.AU.ValidationError]? = nil
        ) {
            self.payrollCalendarId = payrollCalendarId
            self.payRunId = payRunId
            self.payRunPeriodStartDate = payRunPeriodStartDate
            self.payRunPeriodEndDate = payRunPeriodEndDate
            self.payRunStatus = payRunStatus
            self.paymentDate = paymentDate
            self.payslipMessage = payslipMessage
            self.updatedDateUtc = updatedDateUtc
            self.payslips = payslips
            self.wages = wages
            self.deductions = deductions
            self.tax = tax
            self.`super` = `super`
            self.reimbursement = reimbursement
            self.netPay = netPay
            self.validationErrors = validationErrors
        }
    }
}

extension Xero.Payroll.AU.PayRun.PayRunStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DRAFT": .draft
            case "POSTED": .posted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "DRAFT"
        case .posted: "POSTED"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.AU.PayRun {
    public enum PayRunStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case posted
        case other(String)
    }
}
