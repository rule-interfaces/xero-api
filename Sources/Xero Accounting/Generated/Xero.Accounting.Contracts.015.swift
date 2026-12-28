public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct InvoiceReminders: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path {
    public var invoiceReminders: Xero.Accounting.Path.InvoiceReminders { .init(contract: contract) }
}
