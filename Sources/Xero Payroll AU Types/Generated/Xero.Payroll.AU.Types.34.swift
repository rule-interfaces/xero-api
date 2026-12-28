public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.AU {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayslipSummary: Hashable, Sendable, JSON.Coded {
        @Named("EmployeeID")
        public var employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("PayslipID")
        public var payslipId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("FirstName")
        public var firstName: String?
        @Named("LastName")
        public var lastName: String?
        @Named("EmployeeGroup")
        public var employeeGroup: String?
        @Named("Wages")
        public var wages: Double?
        @Named("Deductions")
        public var deductions: Double?
        @Named("Tax")
        public var tax: Double?
        @Named("Super")
        public var `super`: Double?
        @Named("Reimbursements")
        public var reimbursements: Double?
        @Named("NetPay")
        public var netPay: Double?
        @Named("UpdatedDateUTC")
        public var updatedDateUtc: String?

        public init(
            employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            payslipId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            employeeGroup: String? = nil,
            wages: Double? = nil,
            deductions: Double? = nil,
            tax: Double? = nil,
            super: Double? = nil,
            reimbursements: Double? = nil,
            netPay: Double? = nil,
            updatedDateUtc: String? = nil
        ) {
            self.employeeId = employeeId
            self.payslipId = payslipId
            self.firstName = firstName
            self.lastName = lastName
            self.employeeGroup = employeeGroup
            self.wages = wages
            self.deductions = deductions
            self.tax = tax
            self.`super` = `super`
            self.reimbursements = reimbursements
            self.netPay = netPay
            self.updatedDateUtc = updatedDateUtc
        }
    }
}
