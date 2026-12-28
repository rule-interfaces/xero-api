import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoiceReminders: Hashable, Sendable, JSON.Coded {
        @Named("InvoiceReminders")
        public var invoiceReminders: [Xero.Accounting.InvoiceReminder]?

        public init(invoiceReminders: [Xero.Accounting.InvoiceReminder]? = nil) {
            self.invoiceReminders = invoiceReminders
        }
    }
}
