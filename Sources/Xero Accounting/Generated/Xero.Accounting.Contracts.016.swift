import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path.InvoiceReminders {
    public struct Settings: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path.InvoiceReminders {
    public var settings: Xero.Accounting.Path.InvoiceReminders.Settings { .init(contract: contract) }
}

extension Xero.Accounting.Path.InvoiceReminders.Settings {
    public func get() async throws(Xero.Accounting.Failure) -> Xero.Accounting.InvoiceReminders { try await self.contract.invoiceReminders.settings.get() }
}
