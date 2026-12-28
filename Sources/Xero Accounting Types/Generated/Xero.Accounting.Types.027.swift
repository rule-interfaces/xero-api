import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnlineInvoices: Hashable, Sendable, JSON.Coded {
        @Named("OnlineInvoices")
        public var onlineInvoices: [Xero.Accounting.OnlineInvoice]?

        public init(onlineInvoices: [Xero.Accounting.OnlineInvoice]? = nil) {
            self.onlineInvoices = onlineInvoices
        }
    }
}
