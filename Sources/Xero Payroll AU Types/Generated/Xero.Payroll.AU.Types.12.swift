import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.AU {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayRuns: Hashable, Sendable, JSON.Coded {
        @Named("PayRuns")
        public var payRuns: [Xero.Payroll.AU.PayRun]?

        public init(payRuns: [Xero.Payroll.AU.PayRun]? = nil) {
            self.payRuns = payRuns
        }
    }
}
