public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.UK {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payslip: Hashable, Sendable, JSON.Coded {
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
        @Named("totalCourtOrders")
        public var totalCourtOrders: Double?
        @Named("totalBenefits")
        public var totalBenefits: Double?
        @Named("bacsHash")
        public var bacsHash: String?
        @Named("paymentMethod")
        public var paymentMethod: Xero.Payroll.UK.Payslip.PaymentMethod?
        @Named("earningsLines")
        public var earningsLines: [Xero.Payroll.UK.EarningsLine]?
        @Named("leaveEarningsLines")
        public var leaveEarningsLines: [Xero.Payroll.UK.LeaveEarningsLine]?
        @Named("timesheetEarningsLines")
        public var timesheetEarningsLines: [Xero.Payroll.UK.TimesheetEarningsLine]?
        @Named("deductionLines")
        public var deductionLines: [Xero.Payroll.UK.DeductionLine]?
        @Named("reimbursementLines")
        public var reimbursementLines: [Xero.Payroll.UK.ReimbursementLine]?
        @Named("leaveAccrualLines")
        public var leaveAccrualLines: [Xero.Payroll.UK.LeaveAccrualLine]?
        @Named("benefitLines")
        public var benefitLines: [Xero.Payroll.UK.BenefitLine]?
        @Named("paymentLines")
        public var paymentLines: [Xero.Payroll.UK.PaymentLine]?
        @Named("employeeTaxLines")
        public var employeeTaxLines: [Xero.Payroll.UK.TaxLine]?
        @Named("employerTaxLines")
        public var employerTaxLines: [Xero.Payroll.UK.TaxLine]?
        @Named("courtOrderLines")
        public var courtOrderLines: [Xero.Payroll.UK.CourtOrderLine]?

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
            totalCourtOrders: Double? = nil,
            totalBenefits: Double? = nil,
            bacsHash: String? = nil,
            paymentMethod: Xero.Payroll.UK.Payslip.PaymentMethod? = nil,
            earningsLines: [Xero.Payroll.UK.EarningsLine]? = nil,
            leaveEarningsLines: [Xero.Payroll.UK.LeaveEarningsLine]? = nil,
            timesheetEarningsLines: [Xero.Payroll.UK.TimesheetEarningsLine]? = nil,
            deductionLines: [Xero.Payroll.UK.DeductionLine]? = nil,
            reimbursementLines: [Xero.Payroll.UK.ReimbursementLine]? = nil,
            leaveAccrualLines: [Xero.Payroll.UK.LeaveAccrualLine]? = nil,
            benefitLines: [Xero.Payroll.UK.BenefitLine]? = nil,
            paymentLines: [Xero.Payroll.UK.PaymentLine]? = nil,
            employeeTaxLines: [Xero.Payroll.UK.TaxLine]? = nil,
            employerTaxLines: [Xero.Payroll.UK.TaxLine]? = nil,
            courtOrderLines: [Xero.Payroll.UK.CourtOrderLine]? = nil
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
            self.totalCourtOrders = totalCourtOrders
            self.totalBenefits = totalBenefits
            self.bacsHash = bacsHash
            self.paymentMethod = paymentMethod
            self.earningsLines = earningsLines
            self.leaveEarningsLines = leaveEarningsLines
            self.timesheetEarningsLines = timesheetEarningsLines
            self.deductionLines = deductionLines
            self.reimbursementLines = reimbursementLines
            self.leaveAccrualLines = leaveAccrualLines
            self.benefitLines = benefitLines
            self.paymentLines = paymentLines
            self.employeeTaxLines = employeeTaxLines
            self.employerTaxLines = employerTaxLines
            self.courtOrderLines = courtOrderLines
        }
    }
}

extension Xero.Payroll.UK.Payslip.PaymentMethod {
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

extension Xero.Payroll.UK.Payslip {
    public enum PaymentMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cheque
        case electronically
        case manual
        case other(String)
    }
}
