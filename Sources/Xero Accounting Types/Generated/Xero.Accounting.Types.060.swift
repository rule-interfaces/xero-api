import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxRates: Hashable, Sendable, JSON.Coded {
        @Named("TaxRates")
        public var taxRates: [Xero.Accounting.TaxRate]?

        public init(taxRates: [Xero.Accounting.TaxRate]? = nil) {
            self.taxRates = taxRates
        }
    }
}
