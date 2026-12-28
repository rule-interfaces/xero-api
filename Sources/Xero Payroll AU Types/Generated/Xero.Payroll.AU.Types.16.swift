import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.AU {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payslips: Hashable, Sendable, JSON.Coded {
        @Named("Payslips")
        public var payslips: [Xero.Payroll.AU.Payslip]?

        public init(payslips: [Xero.Payroll.AU.Payslip]? = nil) {
            self.payslips = payslips
        }
    }
}
