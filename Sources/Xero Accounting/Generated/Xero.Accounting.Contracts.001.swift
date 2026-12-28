public import HTTP
public import HTTP_Router_Interface
public import Interface
public import Xero_Accounting_Contracts_1
public import Xero_Accounting_Contracts_2

extension XeroAccountingContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var accounts: XeroAccountingContracts1.Accounts { get }
            var batchPayments: XeroAccountingContracts1.BatchPayments { get }
            var bankTransactions: XeroAccountingContracts1.BankTransactions { get }
            var bankTransfers: XeroAccountingContracts1.BankTransfers { get }
            var brandingThemes: XeroAccountingContracts1.BrandingThemes { get }
            var budgets: XeroAccountingContracts1.Budgets { get }
            var contacts: XeroAccountingContracts1.Contacts { get }
            var contactGroups: XeroAccountingContracts1.ContactGroups { get }
            var creditNotes: XeroAccountingContracts1.CreditNotes { get }
            var currencies: XeroAccountingContracts1.Currencies { get }
            var expenseClaims: XeroAccountingContracts1.ExpenseClaims { get }
            var invoices: XeroAccountingContracts1.Invoices { get }
            var invoiceReminders: XeroAccountingContracts1.InvoiceReminders { get }
            var items: XeroAccountingContracts1.Items { get }
            var journals: XeroAccountingContracts2.Journals { get }
            var linkedTransactions: XeroAccountingContracts2.LinkedTransactions { get }
            var manualJournals: XeroAccountingContracts2.ManualJournals { get }
            var organisation: XeroAccountingContracts2.Organisation { get }
            var overpayments: XeroAccountingContracts2.Overpayments { get }
            var payments: XeroAccountingContracts2.Payments { get }
            var paymentServices: XeroAccountingContracts2.PaymentServices { get }
            var prepayments: XeroAccountingContracts2.Prepayments { get }
            var purchaseOrders: XeroAccountingContracts2.PurchaseOrders { get }
            var quotes: XeroAccountingContracts2.Quotes { get }
            var receipts: XeroAccountingContracts2.Receipts { get }
            var repeatingInvoices: XeroAccountingContracts2.RepeatingInvoices { get }
            var reports: XeroAccountingContracts2.Reports { get }
            var setup: XeroAccountingContracts2.Setup { get }
            var taxRates: XeroAccountingContracts2.TaxRates { get }
            var trackingCategories: XeroAccountingContracts2.TrackingCategories { get }
            var users: XeroAccountingContracts2.Users { get }
        }
    }
}

extension XeroAccountingContracts.API: HTTP.Interface {}

extension XeroAccountingContracts.API {
    public typealias Accounts = XeroAccountingContracts1.Accounts
}

extension XeroAccountingContracts.API {
    public typealias BatchPayments = XeroAccountingContracts1.BatchPayments
}

extension XeroAccountingContracts.API {
    public typealias BankTransactions = XeroAccountingContracts1.BankTransactions
}

extension XeroAccountingContracts.API {
    public typealias BankTransfers = XeroAccountingContracts1.BankTransfers
}

extension XeroAccountingContracts.API {
    public typealias BrandingThemes = XeroAccountingContracts1.BrandingThemes
}

extension XeroAccountingContracts.API {
    public typealias Budgets = XeroAccountingContracts1.Budgets
}

extension XeroAccountingContracts.API {
    public typealias Contacts = XeroAccountingContracts1.Contacts
}

extension XeroAccountingContracts.API {
    public typealias ContactGroups = XeroAccountingContracts1.ContactGroups
}

extension XeroAccountingContracts.API {
    public typealias CreditNotes = XeroAccountingContracts1.CreditNotes
}

extension XeroAccountingContracts.API {
    public typealias Currencies = XeroAccountingContracts1.Currencies
}

extension XeroAccountingContracts.API {
    public typealias ExpenseClaims = XeroAccountingContracts1.ExpenseClaims
}

extension XeroAccountingContracts.API {
    public typealias Invoices = XeroAccountingContracts1.Invoices
}

extension XeroAccountingContracts.API {
    public typealias InvoiceReminders = XeroAccountingContracts1.InvoiceReminders
}

extension XeroAccountingContracts.API {
    public typealias Items = XeroAccountingContracts1.Items
}

extension XeroAccountingContracts.API {
    public typealias Journals = XeroAccountingContracts2.Journals
}

extension XeroAccountingContracts.API {
    public typealias LinkedTransactions = XeroAccountingContracts2.LinkedTransactions
}

extension XeroAccountingContracts.API {
    public typealias ManualJournals = XeroAccountingContracts2.ManualJournals
}

extension XeroAccountingContracts.API {
    public typealias Organisation = XeroAccountingContracts2.Organisation
}

extension XeroAccountingContracts.API {
    public typealias Overpayments = XeroAccountingContracts2.Overpayments
}

extension XeroAccountingContracts.API {
    public typealias Payments = XeroAccountingContracts2.Payments
}

extension XeroAccountingContracts.API {
    public typealias PaymentServices = XeroAccountingContracts2.PaymentServices
}

extension XeroAccountingContracts.API {
    public typealias Prepayments = XeroAccountingContracts2.Prepayments
}

extension XeroAccountingContracts.API {
    public typealias PurchaseOrders = XeroAccountingContracts2.PurchaseOrders
}

extension XeroAccountingContracts.API {
    public typealias Quotes = XeroAccountingContracts2.Quotes
}

extension XeroAccountingContracts.API {
    public typealias Receipts = XeroAccountingContracts2.Receipts
}

extension XeroAccountingContracts.API {
    public typealias RepeatingInvoices = XeroAccountingContracts2.RepeatingInvoices
}

extension XeroAccountingContracts.API {
    public typealias Reports = XeroAccountingContracts2.Reports
}

extension XeroAccountingContracts.API {
    public typealias Setup = XeroAccountingContracts2.Setup
}

extension XeroAccountingContracts.API {
    public typealias TaxRates = XeroAccountingContracts2.TaxRates
}

extension XeroAccountingContracts.API {
    public typealias TrackingCategories = XeroAccountingContracts2.TrackingCategories
}

extension XeroAccountingContracts.API {
    public typealias Users = XeroAccountingContracts2.Users
}
