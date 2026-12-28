import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepeatingInvoices: Hashable, Sendable, JSON.Coded {
        @Named("RepeatingInvoices")
        public var repeatingInvoices: [Xero.Accounting.RepeatingInvoice]?

        public init(repeatingInvoices: [Xero.Accounting.RepeatingInvoice]? = nil) {
            self.repeatingInvoices = repeatingInvoices
        }
    }
}
