public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Xero.Payroll.UK {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmployeeTax: Hashable, Sendable, JSON.Coded {
        @Named("starterType")
        public var starterType: String?
        @Named("starterDeclaration")
        public var starterDeclaration: String?
        @Named("taxCode")
        public var taxCode: String?
        @Named("w1M1")
        public var w1M1: Bool?
        @Named("previousTaxablePay")
        public var previousTaxablePay: Double?
        @Named("previousTaxPaid")
        public var previousTaxPaid: Double?
        @Named("studentLoanDeduction")
        public var studentLoanDeduction: String?
        @Named("hasPostGraduateLoans")
        public var hasPostGraduateLoans: Bool?
        @Named("isDirector")
        public var isDirector: Bool?
        @Named("directorshipStartDate")
        public var directorshipStartDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("nicCalculationMethod")
        public var nicCalculationMethod: String?

        public init(
            starterType: String? = nil,
            starterDeclaration: String? = nil,
            taxCode: String? = nil,
            w1M1: Bool? = nil,
            previousTaxablePay: Double? = nil,
            previousTaxPaid: Double? = nil,
            studentLoanDeduction: String? = nil,
            hasPostGraduateLoans: Bool? = nil,
            isDirector: Bool? = nil,
            directorshipStartDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            nicCalculationMethod: String? = nil
        ) {
            self.starterType = starterType
            self.starterDeclaration = starterDeclaration
            self.taxCode = taxCode
            self.w1M1 = w1M1
            self.previousTaxablePay = previousTaxablePay
            self.previousTaxPaid = previousTaxPaid
            self.studentLoanDeduction = studentLoanDeduction
            self.hasPostGraduateLoans = hasPostGraduateLoans
            self.isDirector = isDirector
            self.directorshipStartDate = directorshipStartDate
            self.nicCalculationMethod = nicCalculationMethod
        }
    }
}
