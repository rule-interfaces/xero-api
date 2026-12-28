import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.AU {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayslipObject: Hashable, Sendable, JSON.Coded {
        @Named("Payslip")
        public var payslip: Xero.Payroll.AU.Payslip?

        public init(payslip: Xero.Payroll.AU.Payslip? = nil) {
            self.payslip = payslip
        }
    }
}
