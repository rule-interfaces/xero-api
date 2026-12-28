import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnlineInvoice: Hashable, Sendable, JSON.Coded {
        @Named("OnlineInvoiceUrl")
        public var onlineInvoiceUrl: String?

        public init(onlineInvoiceUrl: String? = nil) {
            self.onlineInvoiceUrl = onlineInvoiceUrl
        }
    }
}
