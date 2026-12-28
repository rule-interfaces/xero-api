public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaySlip: Hashable, Sendable, JSON.Coded {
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
        public var paymentMethod: Xero.Payroll.NZ.PaySlip.PaymentMethod?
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
            paymentMethod: Xero.Payroll.NZ.PaySlip.PaymentMethod? = nil,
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

extension Xero.Payroll.NZ.PaySlip.PaymentMethod {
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

extension Xero.Payroll.NZ.PaySlip {
    public enum PaymentMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cheque
        case electronically
        case manual
        case other(String)
    }
}
