# xero-api

An unofficial interface for the Xero API. Not affiliated with or endorsed by Xero.

An unofficial Swift interface to the Xero API, generated from Xero's OpenAPI descriptions.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/xero-api", branch: "main")`
- `.product(name: "Xero", package: "xero-api")`
- `.product(name: "Xero Accounting", package: "xero-api")`
- `.product(name: "Xero Account Data", package: "xero-api")`
- `.product(name: "Xero App Store", package: "xero-api")`
- `.product(name: "Xero Assets", package: "xero-api")`
- `.product(name: "Xero Bank Feeds", package: "xero-api")`
- `.product(name: "Xero Bank Feeds V2", package: "xero-api")`
- `.product(name: "Xero Files", package: "xero-api")`
- `.product(name: "Xero Finance", package: "xero-api")`
- `.product(name: "Xero Identity", package: "xero-api")`
- `.product(name: "Xero Payroll AU", package: "xero-api")`
- `.product(name: "Xero Payroll AU V2", package: "xero-api")`
- `.product(name: "Xero Payroll NZ", package: "xero-api")`
- `.product(name: "Xero Payroll UK", package: "xero-api")`
- `.product(name: "Xero Projects", package: "xero-api")`
- `.product(name: "Xero Webhooks", package: "xero-api")`
- `.product(name: "Xero HTTP Client", package: "xero-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Xero Test Support", package: "xero-api")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Xero` (library)
- `Xero Accounting` (library)
- `Xero Account Data` (library)
- `Xero App Store` (library)
- `Xero Assets` (library)
- `Xero Bank Feeds` (library)
- `Xero Bank Feeds V2` (library)
- `Xero Files` (library)
- `Xero Finance` (library)
- `Xero Identity` (library)
- `Xero Payroll AU` (library)
- `Xero Payroll AU V2` (library)
- `Xero Payroll NZ` (library)
- `Xero Payroll UK` (library)
- `Xero Projects` (library)
- `Xero Webhooks` (library)
- `Xero HTTP Client` (library)
- `Xero Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Operations

### `XeroAccountDataContracts.API.AccountBalances`

- `list(_:)`: `GET /accountdata.xro/1.0/account-balances`

### `XeroAccountDataContracts.API.AccountMovements`

- `list(_:)`: `GET /accountdata.xro/1.0/account-movements`

### `XeroAccountDataContracts.API.AccountTransactions`

- `list(_:)`: `GET /accountdata.xro/1.0/account-transactions`

### `XeroAccountingContracts1.Accounts`

- `list(_:_:)`: `GET /api.xro/2.0/Accounts`
- `create(_:_:)`: `PUT /api.xro/2.0/Accounts`
- `get(accountId:)`: `GET /api.xro/2.0/Accounts/{accountId}`
- `update(accountId:_:_:)`: `POST /api.xro/2.0/Accounts/{accountId}`
- `delete(accountId:)`: `DELETE /api.xro/2.0/Accounts/{accountId}`

### `XeroAccountingContracts1.Accounts.Attachments`

- `list(accountId:)`: `GET /api.xro/2.0/Accounts/{accountId}/Attachments`
- `get(accountId:attachmentId:_:)`: `GET /api.xro/2.0/Accounts/{accountId}/Attachments/{attachmentId}`
- `get(accountId:fileName:_:)`: `GET /api.xro/2.0/Accounts/{accountId}/Attachments/{fileName}`
- `update(accountId:fileName:_:_:)`: `POST /api.xro/2.0/Accounts/{accountId}/Attachments/{fileName}`
- `create(accountId:fileName:_:_:)`: `PUT /api.xro/2.0/Accounts/{accountId}/Attachments/{fileName}`

### `XeroAccountingContracts1.BankTransactions`

- `list(_:_:)`: `GET /api.xro/2.0/BankTransactions`
- `updateOrCreate(_:_:_:)`: `POST /api.xro/2.0/BankTransactions`
- `create(_:_:_:)`: `PUT /api.xro/2.0/BankTransactions`
- `get(bankTransactionId:_:)`: `GET /api.xro/2.0/BankTransactions/{bankTransactionId}`
- `update(bankTransactionId:_:_:_:)`: `POST /api.xro/2.0/BankTransactions/{bankTransactionId}`

### `XeroAccountingContracts1.BankTransactions.Attachments`

- `list(bankTransactionId:)`: `GET /api.xro/2.0/BankTransactions/{bankTransactionId}/Attachments`
- `get(bankTransactionId:attachmentId:_:)`: `GET /api.xro/2.0/BankTransactions/{bankTransactionId}/Attachments/{attachmentId}`
- `get(bankTransactionId:fileName:_:)`: `GET /api.xro/2.0/BankTransactions/{bankTransactionId}/Attachments/{fileName}`
- `update(bankTransactionId:fileName:_:_:)`: `POST /api.xro/2.0/BankTransactions/{bankTransactionId}/Attachments/{fileName}`
- `create(bankTransactionId:fileName:_:_:)`: `PUT /api.xro/2.0/BankTransactions/{bankTransactionId}/Attachments/{fileName}`

### `XeroAccountingContracts1.BankTransactions.History`

- `list(bankTransactionId:)`: `GET /api.xro/2.0/BankTransactions/{bankTransactionId}/History`
- `create(bankTransactionId:_:_:)`: `PUT /api.xro/2.0/BankTransactions/{bankTransactionId}/History`

### `XeroAccountingContracts1.BankTransfers`

- `list(_:_:)`: `GET /api.xro/2.0/BankTransfers`
- `delete(_:_:_:)`: `POST /api.xro/2.0/BankTransfers`
- `create(_:_:)`: `PUT /api.xro/2.0/BankTransfers`
- `get(bankTransferId:)`: `GET /api.xro/2.0/BankTransfers/{bankTransferId}`
- `delete(bankTransferId:_:_:)`: `POST /api.xro/2.0/BankTransfers/{bankTransferId}`

### `XeroAccountingContracts1.BankTransfers.Attachments`

- `list(bankTransferId:)`: `GET /api.xro/2.0/BankTransfers/{bankTransferId}/Attachments`
- `get(bankTransferId:attachmentId:_:)`: `GET /api.xro/2.0/BankTransfers/{bankTransferId}/Attachments/{attachmentId}`
- `get(bankTransferId:fileName:_:)`: `GET /api.xro/2.0/BankTransfers/{bankTransferId}/Attachments/{fileName}`
- `update(bankTransferId:fileName:_:_:)`: `POST /api.xro/2.0/BankTransfers/{bankTransferId}/Attachments/{fileName}`
- `create(bankTransferId:fileName:_:_:)`: `PUT /api.xro/2.0/BankTransfers/{bankTransferId}/Attachments/{fileName}`

### `XeroAccountingContracts1.BankTransfers.History`

- `list(bankTransferId:)`: `GET /api.xro/2.0/BankTransfers/{bankTransferId}/History`
- `create(bankTransferId:_:_:)`: `PUT /api.xro/2.0/BankTransfers/{bankTransferId}/History`

### `XeroAccountingContracts1.BatchPayments`

- `list(_:_:)`: `GET /api.xro/2.0/BatchPayments`
- `delete(_:_:)`: `POST /api.xro/2.0/BatchPayments`
- `create(_:_:_:)`: `PUT /api.xro/2.0/BatchPayments`
- `get(batchPaymentId:)`: `GET /api.xro/2.0/BatchPayments/{batchPaymentId}`
- `delete(batchPaymentId:_:_:)`: `POST /api.xro/2.0/BatchPayments/{batchPaymentId}`

### `XeroAccountingContracts1.BatchPayments.History`

- `list(batchPaymentId:)`: `GET /api.xro/2.0/BatchPayments/{batchPaymentId}/History`
- `create(batchPaymentId:_:_:)`: `PUT /api.xro/2.0/BatchPayments/{batchPaymentId}/History`

### `XeroAccountingContracts1.BrandingThemes`

- `list()`: `GET /api.xro/2.0/BrandingThemes`
- `get(brandingThemeId:)`: `GET /api.xro/2.0/BrandingThemes/{brandingThemeId}`

### `XeroAccountingContracts1.BrandingThemes.PaymentServices`

- `list(brandingThemeId:)`: `GET /api.xro/2.0/BrandingThemes/{brandingThemeId}/PaymentServices`
- `create(brandingThemeId:_:_:)`: `POST /api.xro/2.0/BrandingThemes/{brandingThemeId}/PaymentServices`

### `XeroAccountingContracts1.Budgets`

- `list(_:)`: `GET /api.xro/2.0/Budgets`
- `get(budgetId:_:)`: `GET /api.xro/2.0/Budgets/{budgetId}`

### `XeroAccountingContracts1.ContactGroups`

- `list(_:)`: `GET /api.xro/2.0/ContactGroups`
- `create(_:_:)`: `PUT /api.xro/2.0/ContactGroups`
- `get(contactGroupId:)`: `GET /api.xro/2.0/ContactGroups/{contactGroupId}`
- `update(contactGroupId:_:_:)`: `POST /api.xro/2.0/ContactGroups/{contactGroupId}`

### `XeroAccountingContracts1.ContactGroups.Contacts`

- `create(contactGroupId:_:_:)`: `PUT /api.xro/2.0/ContactGroups/{contactGroupId}/Contacts`
- `delete(contactGroupId:)`: `DELETE /api.xro/2.0/ContactGroups/{contactGroupId}/Contacts`
- `delete(contactGroupId:contactId:)`: `DELETE /api.xro/2.0/ContactGroups/{contactGroupId}/Contacts/{contactId}`

### `XeroAccountingContracts1.Contacts`

- `list(_:_:)`: `GET /api.xro/2.0/Contacts`
- `updateOrCreate(_:_:_:)`: `POST /api.xro/2.0/Contacts`
- `create(_:_:_:)`: `PUT /api.xro/2.0/Contacts`
- `get(contactNumber:)`: `GET /api.xro/2.0/Contacts/{contactNumber}`
- `get(contactId:)`: `GET /api.xro/2.0/Contacts/{contactId}`
- `update(contactId:_:_:)`: `POST /api.xro/2.0/Contacts/{contactId}`

### `XeroAccountingContracts1.Contacts.Attachments`

- `list(contactId:)`: `GET /api.xro/2.0/Contacts/{contactId}/Attachments`
- `get(contactId:attachmentId:_:)`: `GET /api.xro/2.0/Contacts/{contactId}/Attachments/{attachmentId}`
- `get(contactId:fileName:_:)`: `GET /api.xro/2.0/Contacts/{contactId}/Attachments/{fileName}`
- `update(contactId:fileName:_:_:)`: `POST /api.xro/2.0/Contacts/{contactId}/Attachments/{fileName}`
- `create(contactId:fileName:_:_:)`: `PUT /api.xro/2.0/Contacts/{contactId}/Attachments/{fileName}`

### `XeroAccountingContracts1.Contacts.CISSettings`

- `get(contactId:)`: `GET /api.xro/2.0/Contacts/{contactId}/CISSettings`

### `XeroAccountingContracts1.Contacts.History`

- `list(contactId:)`: `GET /api.xro/2.0/Contacts/{contactId}/History`
- `create(contactId:_:_:)`: `PUT /api.xro/2.0/Contacts/{contactId}/History`

### `XeroAccountingContracts1.CreditNotes`

- `list(_:_:)`: `GET /api.xro/2.0/CreditNotes`
- `updateOrCreate(_:_:_:)`: `POST /api.xro/2.0/CreditNotes`
- `create(_:_:_:)`: `PUT /api.xro/2.0/CreditNotes`
- `get(creditNoteId:_:)`: `GET /api.xro/2.0/CreditNotes/{creditNoteId}`
- `update(creditNoteId:_:_:_:)`: `POST /api.xro/2.0/CreditNotes/{creditNoteId}`

### `XeroAccountingContracts1.CreditNotes.Allocations`

- `create(creditNoteId:_:_:_:)`: `PUT /api.xro/2.0/CreditNotes/{creditNoteId}/Allocations`
- `delete(creditNoteId:allocationId:)`: `DELETE /api.xro/2.0/CreditNotes/{creditNoteId}/Allocations/{allocationId}`

### `XeroAccountingContracts1.CreditNotes.Attachments`

- `list(creditNoteId:)`: `GET /api.xro/2.0/CreditNotes/{creditNoteId}/Attachments`
- `get(creditNoteId:attachmentId:_:)`: `GET /api.xro/2.0/CreditNotes/{creditNoteId}/Attachments/{attachmentId}`
- `get(creditNoteId:fileName:_:)`: `GET /api.xro/2.0/CreditNotes/{creditNoteId}/Attachments/{fileName}`
- `update(creditNoteId:fileName:_:_:)`: `POST /api.xro/2.0/CreditNotes/{creditNoteId}/Attachments/{fileName}`
- `create(creditNoteId:fileName:_:_:_:)`: `PUT /api.xro/2.0/CreditNotes/{creditNoteId}/Attachments/{fileName}`

### `XeroAccountingContracts1.CreditNotes.History`

- `list(creditNoteId:)`: `GET /api.xro/2.0/CreditNotes/{creditNoteId}/History`
- `create(creditNoteId:_:_:)`: `PUT /api.xro/2.0/CreditNotes/{creditNoteId}/History`

### `XeroAccountingContracts1.CreditNotes.Pdf`

- `get(creditNoteId:)`: `GET /api.xro/2.0/CreditNotes/{creditNoteId}/pdf`

### `XeroAccountingContracts1.Currencies`

- `list(_:)`: `GET /api.xro/2.0/Currencies`
- `create(_:_:)`: `PUT /api.xro/2.0/Currencies`

### `XeroAccountingContracts1.ExpenseClaims`

- `list(_:_:)`: `GET /api.xro/2.0/ExpenseClaims`
- `create(_:_:)`: `PUT /api.xro/2.0/ExpenseClaims`
- `get(expenseClaimId:)`: `GET /api.xro/2.0/ExpenseClaims/{expenseClaimId}`
- `update(expenseClaimId:_:_:)`: `POST /api.xro/2.0/ExpenseClaims/{expenseClaimId}`

### `XeroAccountingContracts1.ExpenseClaims.History`

- `list(expenseClaimId:)`: `GET /api.xro/2.0/ExpenseClaims/{expenseClaimId}/History`
- `create(expenseClaimId:_:_:)`: `PUT /api.xro/2.0/ExpenseClaims/{expenseClaimId}/History`

### `XeroAccountingContracts1.InvoiceReminders.Settings`

- `get()`: `GET /api.xro/2.0/InvoiceReminders/Settings`

### `XeroAccountingContracts1.Invoices`

- `list(_:_:)`: `GET /api.xro/2.0/Invoices`
- `updateOrCreate(_:_:_:)`: `POST /api.xro/2.0/Invoices`
- `create(_:_:_:)`: `PUT /api.xro/2.0/Invoices`
- `get(invoiceId:_:)`: `GET /api.xro/2.0/Invoices/{invoiceId}`
- `update(invoiceId:_:_:_:)`: `POST /api.xro/2.0/Invoices/{invoiceId}`
- `email(invoiceId:_:_:)`: `POST /api.xro/2.0/Invoices/{invoiceId}/Email`

### `XeroAccountingContracts1.Invoices.Attachments`

- `list(invoiceId:)`: `GET /api.xro/2.0/Invoices/{invoiceId}/Attachments`
- `get(invoiceId:attachmentId:_:)`: `GET /api.xro/2.0/Invoices/{invoiceId}/Attachments/{attachmentId}`
- `get(invoiceId:fileName:_:)`: `GET /api.xro/2.0/Invoices/{invoiceId}/Attachments/{fileName}`
- `update(invoiceId:fileName:_:_:)`: `POST /api.xro/2.0/Invoices/{invoiceId}/Attachments/{fileName}`
- `create(invoiceId:fileName:_:_:_:)`: `PUT /api.xro/2.0/Invoices/{invoiceId}/Attachments/{fileName}`

### `XeroAccountingContracts1.Invoices.History`

- `list(invoiceId:)`: `GET /api.xro/2.0/Invoices/{invoiceId}/History`
- `create(invoiceId:_:_:)`: `PUT /api.xro/2.0/Invoices/{invoiceId}/History`

### `XeroAccountingContracts1.Invoices.OnlineInvoice`

- `get(invoiceId:)`: `GET /api.xro/2.0/Invoices/{invoiceId}/OnlineInvoice`

### `XeroAccountingContracts1.Invoices.Pdf`

- `get(invoiceId:)`: `GET /api.xro/2.0/Invoices/{invoiceId}/pdf`

### `XeroAccountingContracts1.Items`

- `list(_:_:)`: `GET /api.xro/2.0/Items`
- `updateOrCreate(_:_:_:)`: `POST /api.xro/2.0/Items`
- `create(_:_:_:)`: `PUT /api.xro/2.0/Items`
- `get(itemId:_:)`: `GET /api.xro/2.0/Items/{itemId}`
- `update(itemId:_:_:_:)`: `POST /api.xro/2.0/Items/{itemId}`
- `delete(itemId:)`: `DELETE /api.xro/2.0/Items/{itemId}`

### `XeroAccountingContracts1.Items.History`

- `list(itemId:)`: `GET /api.xro/2.0/Items/{itemId}/History`
- `create(itemId:_:_:)`: `PUT /api.xro/2.0/Items/{itemId}/History`

### `XeroAccountingContracts2.Journals`

- `list(_:_:)`: `GET /api.xro/2.0/Journals`
- `get(journalId:)`: `GET /api.xro/2.0/Journals/{journalId}`
- `get(journalNumber:)`: `GET /api.xro/2.0/Journals/{journalNumber}`

### `XeroAccountingContracts2.LinkedTransactions`

- `list(_:)`: `GET /api.xro/2.0/LinkedTransactions`
- `create(_:_:)`: `PUT /api.xro/2.0/LinkedTransactions`
- `get(linkedTransactionId:)`: `GET /api.xro/2.0/LinkedTransactions/{linkedTransactionId}`
- `update(linkedTransactionId:_:_:)`: `POST /api.xro/2.0/LinkedTransactions/{linkedTransactionId}`
- `delete(linkedTransactionId:)`: `DELETE /api.xro/2.0/LinkedTransactions/{linkedTransactionId}`

### `XeroAccountingContracts2.ManualJournals`

- `list(_:_:)`: `GET /api.xro/2.0/ManualJournals`
- `updateOrCreate(_:_:_:)`: `POST /api.xro/2.0/ManualJournals`
- `create(_:_:_:)`: `PUT /api.xro/2.0/ManualJournals`
- `get(manualJournalId:)`: `GET /api.xro/2.0/ManualJournals/{manualJournalId}`
- `update(manualJournalId:_:_:)`: `POST /api.xro/2.0/ManualJournals/{manualJournalId}`

### `XeroAccountingContracts2.ManualJournals.Attachments`

- `list(manualJournalId:)`: `GET /api.xro/2.0/ManualJournals/{manualJournalId}/Attachments`
- `get(manualJournalId:attachmentId:_:)`: `GET /api.xro/2.0/ManualJournals/{manualJournalId}/Attachments/{attachmentId}`
- `get(manualJournalId:fileName:_:)`: `GET /api.xro/2.0/ManualJournals/{manualJournalId}/Attachments/{fileName}`
- `update(manualJournalId:fileName:_:_:)`: `POST /api.xro/2.0/ManualJournals/{manualJournalId}/Attachments/{fileName}`
- `create(manualJournalId:fileName:_:_:)`: `PUT /api.xro/2.0/ManualJournals/{manualJournalId}/Attachments/{fileName}`

### `XeroAccountingContracts2.ManualJournals.History`

- `list(manualJournalId:)`: `GET /api.xro/2.0/ManualJournals/{manualJournalId}/History`
- `create(manualJournalId:_:_:)`: `PUT /api.xro/2.0/ManualJournals/{manualJournalId}/History`

### `XeroAccountingContracts2.Organisation`

- `get()`: `GET /api.xro/2.0/Organisation`

### `XeroAccountingContracts2.Organisation.Actions`

- `list()`: `GET /api.xro/2.0/Organisation/Actions`

### `XeroAccountingContracts2.Organisation.CISSettings`

- `get(organisationId:)`: `GET /api.xro/2.0/Organisation/{organisationId}/CISSettings`

### `XeroAccountingContracts2.Overpayments`

- `list(_:_:)`: `GET /api.xro/2.0/Overpayments`
- `get(overpaymentId:)`: `GET /api.xro/2.0/Overpayments/{overpaymentId}`

### `XeroAccountingContracts2.Overpayments.Allocations`

- `create(overpaymentId:_:_:_:)`: `PUT /api.xro/2.0/Overpayments/{overpaymentId}/Allocations`
- `delete(overpaymentId:allocationId:)`: `DELETE /api.xro/2.0/Overpayments/{overpaymentId}/Allocations/{allocationId}`

### `XeroAccountingContracts2.Overpayments.History`

- `list(overpaymentId:)`: `GET /api.xro/2.0/Overpayments/{overpaymentId}/History`
- `create(overpaymentId:_:_:)`: `PUT /api.xro/2.0/Overpayments/{overpaymentId}/History`

### `XeroAccountingContracts2.PaymentServices`

- `list()`: `GET /api.xro/2.0/PaymentServices`
- `create(_:_:)`: `PUT /api.xro/2.0/PaymentServices`

### `XeroAccountingContracts2.Payments`

- `list(_:_:)`: `GET /api.xro/2.0/Payments`
- `create(_:_:)`: `POST /api.xro/2.0/Payments`
- `create(_:_:_:)`: `PUT /api.xro/2.0/Payments`
- `get(paymentId:)`: `GET /api.xro/2.0/Payments/{paymentId}`
- `delete(paymentId:_:_:)`: `POST /api.xro/2.0/Payments/{paymentId}`

### `XeroAccountingContracts2.Payments.History`

- `list(paymentId:)`: `GET /api.xro/2.0/Payments/{paymentId}/History`
- `create(paymentId:_:_:)`: `PUT /api.xro/2.0/Payments/{paymentId}/History`

### `XeroAccountingContracts2.Prepayments`

- `list(_:_:)`: `GET /api.xro/2.0/Prepayments`
- `get(prepaymentId:)`: `GET /api.xro/2.0/Prepayments/{prepaymentId}`

### `XeroAccountingContracts2.Prepayments.Allocations`

- `create(prepaymentId:_:_:_:)`: `PUT /api.xro/2.0/Prepayments/{prepaymentId}/Allocations`
- `delete(prepaymentId:allocationId:)`: `DELETE /api.xro/2.0/Prepayments/{prepaymentId}/Allocations/{allocationId}`

### `XeroAccountingContracts2.Prepayments.History`

- `list(prepaymentId:)`: `GET /api.xro/2.0/Prepayments/{prepaymentId}/History`
- `create(prepaymentId:_:_:)`: `PUT /api.xro/2.0/Prepayments/{prepaymentId}/History`

### `XeroAccountingContracts2.PurchaseOrders`

- `list(_:_:)`: `GET /api.xro/2.0/PurchaseOrders`
- `updateOrCreate(_:_:_:)`: `POST /api.xro/2.0/PurchaseOrders`
- `create(_:_:_:)`: `PUT /api.xro/2.0/PurchaseOrders`
- `get(purchaseOrderId:)`: `GET /api.xro/2.0/PurchaseOrders/{purchaseOrderId}`
- `update(purchaseOrderId:_:_:)`: `POST /api.xro/2.0/PurchaseOrders/{purchaseOrderId}`
- `get(purchaseOrderNumber:)`: `GET /api.xro/2.0/PurchaseOrders/{purchaseOrderNumber}`

### `XeroAccountingContracts2.PurchaseOrders.Attachments`

- `list(purchaseOrderId:)`: `GET /api.xro/2.0/PurchaseOrders/{purchaseOrderId}/Attachments`
- `get(purchaseOrderId:attachmentId:_:)`: `GET /api.xro/2.0/PurchaseOrders/{purchaseOrderId}/Attachments/{attachmentId}`
- `get(purchaseOrderId:fileName:_:)`: `GET /api.xro/2.0/PurchaseOrders/{purchaseOrderId}/Attachments/{fileName}`
- `update(purchaseOrderId:fileName:_:_:)`: `POST /api.xro/2.0/PurchaseOrders/{purchaseOrderId}/Attachments/{fileName}`
- `create(purchaseOrderId:fileName:_:_:)`: `PUT /api.xro/2.0/PurchaseOrders/{purchaseOrderId}/Attachments/{fileName}`

### `XeroAccountingContracts2.PurchaseOrders.History`

- `list(purchaseOrderId:)`: `GET /api.xro/2.0/PurchaseOrders/{purchaseOrderId}/History`
- `create(purchaseOrderId:_:_:)`: `PUT /api.xro/2.0/PurchaseOrders/{purchaseOrderId}/History`

### `XeroAccountingContracts2.PurchaseOrders.Pdf`

- `get(purchaseOrderId:)`: `GET /api.xro/2.0/PurchaseOrders/{purchaseOrderId}/pdf`

### `XeroAccountingContracts2.Quotes`

- `list(_:_:)`: `GET /api.xro/2.0/Quotes`
- `updateOrCreate(_:_:_:)`: `POST /api.xro/2.0/Quotes`
- `create(_:_:_:)`: `PUT /api.xro/2.0/Quotes`
- `get(quoteId:)`: `GET /api.xro/2.0/Quotes/{quoteId}`
- `update(quoteId:_:_:)`: `POST /api.xro/2.0/Quotes/{quoteId}`

### `XeroAccountingContracts2.Quotes.Attachments`

- `list(quoteId:)`: `GET /api.xro/2.0/Quotes/{quoteId}/Attachments`
- `get(quoteId:attachmentId:_:)`: `GET /api.xro/2.0/Quotes/{quoteId}/Attachments/{attachmentId}`
- `get(quoteId:fileName:_:)`: `GET /api.xro/2.0/Quotes/{quoteId}/Attachments/{fileName}`
- `update(quoteId:fileName:_:_:)`: `POST /api.xro/2.0/Quotes/{quoteId}/Attachments/{fileName}`
- `create(quoteId:fileName:_:_:)`: `PUT /api.xro/2.0/Quotes/{quoteId}/Attachments/{fileName}`

### `XeroAccountingContracts2.Quotes.History`

- `list(quoteId:)`: `GET /api.xro/2.0/Quotes/{quoteId}/History`
- `create(quoteId:_:_:)`: `PUT /api.xro/2.0/Quotes/{quoteId}/History`

### `XeroAccountingContracts2.Quotes.Pdf`

- `get(quoteId:)`: `GET /api.xro/2.0/Quotes/{quoteId}/pdf`

### `XeroAccountingContracts2.Receipts`

- `list(_:_:)`: `GET /api.xro/2.0/Receipts`
- `create(_:_:_:)`: `PUT /api.xro/2.0/Receipts`
- `get(receiptId:_:)`: `GET /api.xro/2.0/Receipts/{receiptId}`
- `update(receiptId:_:_:_:)`: `POST /api.xro/2.0/Receipts/{receiptId}`

### `XeroAccountingContracts2.Receipts.Attachments`

- `list(receiptId:)`: `GET /api.xro/2.0/Receipts/{receiptId}/Attachments`
- `get(receiptId:attachmentId:_:)`: `GET /api.xro/2.0/Receipts/{receiptId}/Attachments/{attachmentId}`
- `get(receiptId:fileName:_:)`: `GET /api.xro/2.0/Receipts/{receiptId}/Attachments/{fileName}`
- `update(receiptId:fileName:_:_:)`: `POST /api.xro/2.0/Receipts/{receiptId}/Attachments/{fileName}`
- `create(receiptId:fileName:_:_:)`: `PUT /api.xro/2.0/Receipts/{receiptId}/Attachments/{fileName}`

### `XeroAccountingContracts2.Receipts.History`

- `list(receiptId:)`: `GET /api.xro/2.0/Receipts/{receiptId}/History`
- `create(receiptId:_:_:)`: `PUT /api.xro/2.0/Receipts/{receiptId}/History`

### `XeroAccountingContracts2.RepeatingInvoices`

- `list(_:)`: `GET /api.xro/2.0/RepeatingInvoices`
- `updateOrCreate(_:_:_:)`: `POST /api.xro/2.0/RepeatingInvoices`
- `create(_:_:_:)`: `PUT /api.xro/2.0/RepeatingInvoices`
- `get(repeatingInvoiceId:)`: `GET /api.xro/2.0/RepeatingInvoices/{repeatingInvoiceId}`
- `update(repeatingInvoiceId:_:_:)`: `POST /api.xro/2.0/RepeatingInvoices/{repeatingInvoiceId}`

### `XeroAccountingContracts2.RepeatingInvoices.Attachments`

- `list(repeatingInvoiceId:)`: `GET /api.xro/2.0/RepeatingInvoices/{repeatingInvoiceId}/Attachments`
- `get(repeatingInvoiceId:attachmentId:_:)`: `GET /api.xro/2.0/RepeatingInvoices/{repeatingInvoiceId}/Attachments/{attachmentId}`
- `get(repeatingInvoiceId:fileName:_:)`: `GET /api.xro/2.0/RepeatingInvoices/{repeatingInvoiceId}/Attachments/{fileName}`
- `update(repeatingInvoiceId:fileName:_:_:)`: `POST /api.xro/2.0/RepeatingInvoices/{repeatingInvoiceId}/Attachments/{fileName}`
- `create(repeatingInvoiceId:fileName:_:_:)`: `PUT /api.xro/2.0/RepeatingInvoices/{repeatingInvoiceId}/Attachments/{fileName}`

### `XeroAccountingContracts2.RepeatingInvoices.History`

- `list(repeatingInvoiceId:)`: `GET /api.xro/2.0/RepeatingInvoices/{repeatingInvoiceId}/History`
- `create(repeatingInvoiceId:_:_:)`: `PUT /api.xro/2.0/RepeatingInvoices/{repeatingInvoiceId}/History`

### `XeroAccountingContracts2.Reports`

- `get(reportId:)`: `GET /api.xro/2.0/Reports/{reportId}`
- `list()`: `GET /api.xro/2.0/Reports`

### `XeroAccountingContracts2.Reports.AgedPayablesByContact`

- `get(_:)`: `GET /api.xro/2.0/Reports/AgedPayablesByContact`

### `XeroAccountingContracts2.Reports.AgedReceivablesByContact`

- `get(_:)`: `GET /api.xro/2.0/Reports/AgedReceivablesByContact`

### `XeroAccountingContracts2.Reports.BalanceSheet`

- `get(_:)`: `GET /api.xro/2.0/Reports/BalanceSheet`

### `XeroAccountingContracts2.Reports.BankSummary`

- `get(_:)`: `GET /api.xro/2.0/Reports/BankSummary`

### `XeroAccountingContracts2.Reports.BudgetSummary`

- `get(_:)`: `GET /api.xro/2.0/Reports/BudgetSummary`

### `XeroAccountingContracts2.Reports.ExecutiveSummary`

- `get(_:)`: `GET /api.xro/2.0/Reports/ExecutiveSummary`

### `XeroAccountingContracts2.Reports.ProfitAndLoss`

- `get(_:)`: `GET /api.xro/2.0/Reports/ProfitAndLoss`

### `XeroAccountingContracts2.Reports.TenNinetyNine`

- `get(_:)`: `GET /api.xro/2.0/Reports/TenNinetyNine`

### `XeroAccountingContracts2.Reports.TrialBalance`

- `get(_:)`: `GET /api.xro/2.0/Reports/TrialBalance`

### `XeroAccountingContracts2.Setup`

- `create(_:_:)`: `POST /api.xro/2.0/Setup`

### `XeroAccountingContracts2.TaxRates`

- `list(_:)`: `GET /api.xro/2.0/TaxRates`
- `update(_:_:)`: `POST /api.xro/2.0/TaxRates`
- `create(_:_:)`: `PUT /api.xro/2.0/TaxRates`
- `get(taxType:)`: `GET /api.xro/2.0/TaxRates/{taxType}`

### `XeroAccountingContracts2.TrackingCategories`

- `list(_:)`: `GET /api.xro/2.0/TrackingCategories`
- `create(_:_:)`: `PUT /api.xro/2.0/TrackingCategories`
- `get(trackingCategoryId:)`: `GET /api.xro/2.0/TrackingCategories/{trackingCategoryId}`
- `update(trackingCategoryId:_:_:)`: `POST /api.xro/2.0/TrackingCategories/{trackingCategoryId}`
- `delete(trackingCategoryId:)`: `DELETE /api.xro/2.0/TrackingCategories/{trackingCategoryId}`

### `XeroAccountingContracts2.TrackingCategories.Options`

- `create(trackingCategoryId:_:_:)`: `PUT /api.xro/2.0/TrackingCategories/{trackingCategoryId}/Options`
- `update(trackingCategoryId:trackingOptionId:_:_:)`: `POST /api.xro/2.0/TrackingCategories/{trackingCategoryId}/Options/{trackingOptionId}`
- `delete(trackingCategoryId:trackingOptionId:)`: `DELETE /api.xro/2.0/TrackingCategories/{trackingCategoryId}/Options/{trackingOptionId}`

### `XeroAccountingContracts2.Users`

- `list(_:_:)`: `GET /api.xro/2.0/Users`
- `get(userId:)`: `GET /api.xro/2.0/Users/{userId}`

### `XeroAppStoreContracts.API.Subscriptions`

- `get(subscriptionId:)`: `GET /appstore/2.0/subscriptions/{subscriptionId}`

### `XeroAppStoreContracts.API.Subscriptions.Items.UsageRecords`

- `create(subscriptionId:subscriptionItemId:_:_:)`: `POST /appstore/2.0/subscriptions/{subscriptionId}/items/{subscriptionItemId}/usage-records`
- `replace(subscriptionId:subscriptionItemId:usageRecordId:_:_:)`: `PUT /appstore/2.0/subscriptions/{subscriptionId}/items/{subscriptionItemId}/usage-records/{usageRecordId}`

### `XeroAppStoreContracts.API.Subscriptions.UsageRecords`

- `list(subscriptionId:)`: `GET /appstore/2.0/subscriptions/{subscriptionId}/usage-records`

### `XeroAssetsContracts.API.AssetTypes`

- `list()`: `GET /assets.xro/1.0/AssetTypes`
- `create(_:_:)`: `POST /assets.xro/1.0/AssetTypes`

### `XeroAssetsContracts.API.Assets`

- `list(_:)`: `GET /assets.xro/1.0/Assets`
- `create(_:_:)`: `POST /assets.xro/1.0/Assets`
- `get(id:)`: `GET /assets.xro/1.0/Assets/{id}`

### `XeroAssetsContracts.API.Settings`

- `get()`: `GET /assets.xro/1.0/Settings`

### `XeroBankFeedsContracts.API.FeedConnections`

- `list(_:)`: `GET /bankfeeds.xro/1.0/FeedConnections`
- `create(_:_:)`: `POST /bankfeeds.xro/1.0/FeedConnections`
- `get(id:)`: `GET /bankfeeds.xro/1.0/FeedConnections/{id}`

### `XeroBankFeedsContracts.API.FeedConnections.DeleteRequests`

- `delete(_:_:)`: `POST /bankfeeds.xro/1.0/FeedConnections/DeleteRequests`

### `XeroBankFeedsContracts.API.Statements`

- `list(_:_:)`: `GET /bankfeeds.xro/1.0/Statements`
- `create(_:_:)`: `POST /bankfeeds.xro/1.0/Statements`
- `get(statementId:)`: `GET /bankfeeds.xro/1.0/Statements/{statementId}`

### `XeroBankFeedsV2Contracts.API.FeedConnections`

- `list(_:)`: `GET /bankfeeds.xro/2.0/FeedConnections`
- `get(id:)`: `GET /bankfeeds.xro/2.0/FeedConnections/{id}`

### `XeroBankFeedsV2Contracts.API.FeedConnections.DeleteRequests`

- `delete(_:)`: `POST /bankfeeds.xro/2.0/FeedConnections/DeleteRequests`

### `XeroBankFeedsV2Contracts.API.FeedConnections.ExistingAccount`

- `create(_:)`: `POST /bankfeeds.xro/2.0/FeedConnections/ExistingAccount`

### `XeroBankFeedsV2Contracts.API.FeedConnections.NewAccount`

- `create(_:)`: `POST /bankfeeds.xro/2.0/FeedConnections/NewAccount`

### `XeroFilesContracts.API.Associations`

- `list(objectId:_:)`: `GET /files.xro/1.0/Associations/{objectId}`

### `XeroFilesContracts.API.Associations.Count`

- `get(_:)`: `GET /files.xro/1.0/Associations/Count`

### `XeroFilesContracts.API.Files`

- `list(_:)`: `GET /files.xro/1.0/Files`
- `create(_:_:)`: `POST /files.xro/1.0/Files`
- `get(fileId:)`: `GET /files.xro/1.0/Files/{fileId}`
- `update(fileId:_:_:)`: `PUT /files.xro/1.0/Files/{fileId}`
- `delete(fileId:)`: `DELETE /files.xro/1.0/Files/{fileId}`
- `create(folderId:_:_:)`: `POST /files.xro/1.0/Files/{folderId}`

### `XeroFilesContracts.API.Files.Associations`

- `list(fileId:)`: `GET /files.xro/1.0/Files/{fileId}/Associations`
- `create(fileId:_:_:)`: `POST /files.xro/1.0/Files/{fileId}/Associations`
- `delete(fileId:objectId:)`: `DELETE /files.xro/1.0/Files/{fileId}/Associations/{objectId}`

### `XeroFilesContracts.API.Files.Content`

- `get(fileId:)`: `GET /files.xro/1.0/Files/{fileId}/Content`

### `XeroFilesContracts.API.Folders`

- `list(_:)`: `GET /files.xro/1.0/Folders`
- `create(_:_:)`: `POST /files.xro/1.0/Folders`
- `get(folderId:)`: `GET /files.xro/1.0/Folders/{folderId}`
- `update(folderId:_:_:)`: `PUT /files.xro/1.0/Folders/{folderId}`
- `delete(folderId:)`: `DELETE /files.xro/1.0/Folders/{folderId}`

### `XeroFilesContracts.API.Inbox`

- `get()`: `GET /files.xro/1.0/Inbox`

### `XeroFinanceContracts.API.BankStatementsPlus.Statements`

- `list(_:)`: `GET /finance.xro/1.0/BankStatementsPlus/statements`

### `XeroFinanceContracts.API.CashValidation`

- `list(_:)`: `GET /finance.xro/1.0/CashValidation`

### `XeroFinanceContracts.API.FinancialStatements.BalanceSheet`

- `get(_:)`: `GET /finance.xro/1.0/FinancialStatements/BalanceSheet`

### `XeroFinanceContracts.API.FinancialStatements.Cashflow`

- `get(_:)`: `GET /finance.xro/1.0/FinancialStatements/Cashflow`

### `XeroFinanceContracts.API.FinancialStatements.Contacts.Expense`

- `get(_:)`: `GET /finance.xro/1.0/FinancialStatements/contacts/expense`

### `XeroFinanceContracts.API.FinancialStatements.Contacts.Revenue`

- `get(_:)`: `GET /finance.xro/1.0/FinancialStatements/contacts/revenue`

### `XeroFinanceContracts.API.FinancialStatements.ProfitAndLoss`

- `get(_:)`: `GET /finance.xro/1.0/FinancialStatements/ProfitAndLoss`

### `XeroFinanceContracts.API.FinancialStatements.TrialBalance`

- `get(_:)`: `GET /finance.xro/1.0/FinancialStatements/TrialBalance`

### `XeroIdentityContracts.API.Connections`

- `list(_:)`: `GET /Connections`
- `delete(id:)`: `DELETE /Connections/{id}`

### `XeroPayrollAUContracts.API.Employees`

- `list(_:_:)`: `GET /payroll.xro/1.0/Employees`
- `create(_:_:)`: `POST /payroll.xro/1.0/Employees`
- `get(employeeId:)`: `GET /payroll.xro/1.0/Employees/{employeeId}`
- `update(employeeId:_:_:)`: `POST /payroll.xro/1.0/Employees/{employeeId}`

### `XeroPayrollAUContracts.API.LeaveApplications`

- `list(_:_:)`: `GET /payroll.xro/1.0/LeaveApplications`
- `create(_:_:)`: `POST /payroll.xro/1.0/LeaveApplications`
- `get(leaveApplicationId:)`: `GET /payroll.xro/1.0/LeaveApplications/{leaveApplicationId}`
- `update(leaveApplicationId:_:_:)`: `POST /payroll.xro/1.0/LeaveApplications/{leaveApplicationId}`
- `approve(leaveApplicationId:_:)`: `POST /payroll.xro/1.0/LeaveApplications/{leaveApplicationId}/approve`
- `reject(leaveApplicationId:_:)`: `POST /payroll.xro/1.0/LeaveApplications/{leaveApplicationId}/reject`

### `XeroPayrollAUContracts.API.LeaveApplications.V2`

- `list(_:_:)`: `GET /payroll.xro/1.0/LeaveApplications/v2`

### `XeroPayrollAUContracts.API.PayItems`

- `get(_:_:)`: `GET /payroll.xro/1.0/PayItems`
- `create(_:_:)`: `POST /payroll.xro/1.0/PayItems`

### `XeroPayrollAUContracts.API.PayRuns`

- `list(_:_:)`: `GET /payroll.xro/1.0/PayRuns`
- `create(_:_:)`: `POST /payroll.xro/1.0/PayRuns`
- `get(payRunId:)`: `GET /payroll.xro/1.0/PayRuns/{payRunId}`
- `update(payRunId:_:_:)`: `POST /payroll.xro/1.0/PayRuns/{payRunId}`

### `XeroPayrollAUContracts.API.PayrollCalendars`

- `list(_:_:)`: `GET /payroll.xro/1.0/PayrollCalendars`
- `create(_:_:)`: `POST /payroll.xro/1.0/PayrollCalendars`
- `get(payrollCalendarId:)`: `GET /payroll.xro/1.0/PayrollCalendars/{payrollCalendarId}`

### `XeroPayrollAUContracts.API.Payslip`

- `get(payslipId:)`: `GET /payroll.xro/1.0/Payslip/{payslipId}`
- `update(payslipId:_:_:)`: `POST /payroll.xro/1.0/Payslip/{payslipId}`

### `XeroPayrollAUContracts.API.Settings`

- `get()`: `GET /payroll.xro/1.0/Settings`

### `XeroPayrollAUContracts.API.SuperfundProducts`

- `list(_:)`: `GET /payroll.xro/1.0/SuperfundProducts`

### `XeroPayrollAUContracts.API.Superfunds`

- `list(_:_:)`: `GET /payroll.xro/1.0/Superfunds`
- `create(_:_:)`: `POST /payroll.xro/1.0/Superfunds`
- `get(superFundId:)`: `GET /payroll.xro/1.0/Superfunds/{superFundId}`
- `update(superFundId:_:_:)`: `POST /payroll.xro/1.0/Superfunds/{superFundId}`

### `XeroPayrollAUContracts.API.Timesheets`

- `list(_:_:)`: `GET /payroll.xro/1.0/Timesheets`
- `create(_:_:)`: `POST /payroll.xro/1.0/Timesheets`
- `get(timesheetId:)`: `GET /payroll.xro/1.0/Timesheets/{timesheetId}`
- `update(timesheetId:_:_:)`: `POST /payroll.xro/1.0/Timesheets/{timesheetId}`

### `XeroPayrollAUV2Contracts.API.Timesheets`

- `list(_:)`: `GET /payroll.xro/2.0/Timesheets`
- `create(_:_:)`: `POST /payroll.xro/2.0/Timesheets`
- `get(timesheetId:)`: `GET /payroll.xro/2.0/Timesheets/{timesheetId}`
- `delete(timesheetId:)`: `DELETE /payroll.xro/2.0/Timesheets/{timesheetId}`
- `approve(timesheetId:_:)`: `POST /payroll.xro/2.0/Timesheets/{timesheetId}/Approve`
- `revertToDraft(timesheetId:_:)`: `POST /payroll.xro/2.0/Timesheets/{timesheetId}/RevertToDraft`

### `XeroPayrollAUV2Contracts.API.Timesheets.Lines`

- `create(timesheetId:_:_:)`: `POST /payroll.xro/2.0/Timesheets/{timesheetId}/Lines`
- `update(timesheetId:timesheetLineId:_:_:)`: `PUT /payroll.xro/2.0/Timesheets/{timesheetId}/Lines/{timesheetLineId}`
- `delete(timesheetId:timesheetLineId:)`: `DELETE /payroll.xro/2.0/Timesheets/{timesheetId}/Lines/{timesheetLineId}`

### `XeroPayrollNZContracts.API.Deductions`

- `list(_:)`: `GET /payroll.xro/2.0/Deductions`
- `create(_:_:)`: `POST /payroll.xro/2.0/Deductions`
- `get(deductionId:)`: `GET /payroll.xro/2.0/Deductions/{deductionId}`

### `XeroPayrollNZContracts.API.EarningsRates`

- `list(_:)`: `GET /payroll.xro/2.0/EarningsRates`
- `create(_:_:)`: `POST /payroll.xro/2.0/EarningsRates`
- `get(earningsRateId:)`: `GET /payroll.xro/2.0/EarningsRates/{earningsRateId}`

### `XeroPayrollNZContracts.API.Employees`

- `list(_:)`: `GET /payroll.xro/2.0/Employees`
- `create(_:_:)`: `POST /payroll.xro/2.0/Employees`
- `get(employeeId:)`: `GET /payroll.xro/2.0/Employees/{employeeId}`
- `update(employeeId:_:_:)`: `PUT /payroll.xro/2.0/Employees/{employeeId}`
- `employment(employeeId:_:_:)`: `POST /payroll.xro/2.0/Employees/{employeeId}/Employment`
- `leaveSetup(employeeId:_:_:)`: `POST /payroll.xro/2.0/Employees/{employeeId}/LeaveSetup`
- `payTemplateEarnings(employeeId:_:_:)`: `POST /payroll.xro/2.0/Employees/{employeeId}/PayTemplateEarnings`

### `XeroPayrollNZContracts.API.Employees.Leave`

- `list(employeeId:)`: `GET /payroll.xro/2.0/Employees/{employeeId}/Leave`
- `create(employeeId:_:_:)`: `POST /payroll.xro/2.0/Employees/{employeeId}/Leave`
- `update(employeeId:leaveId:_:_:)`: `PUT /payroll.xro/2.0/Employees/{employeeId}/Leave/{leaveId}`
- `delete(employeeId:leaveId:)`: `DELETE /payroll.xro/2.0/Employees/{employeeId}/Leave/{leaveId}`

### `XeroPayrollNZContracts.API.Employees.LeaveBalances`

- `list(employeeId:)`: `GET /payroll.xro/2.0/Employees/{employeeId}/LeaveBalances`

### `XeroPayrollNZContracts.API.Employees.LeavePeriods`

- `list(employeeId:_:)`: `GET /payroll.xro/2.0/Employees/{employeeId}/LeavePeriods`

### `XeroPayrollNZContracts.API.Employees.LeaveTypes`

- `list(employeeId:)`: `GET /payroll.xro/2.0/Employees/{employeeId}/LeaveTypes`
- `create(employeeId:_:_:)`: `POST /payroll.xro/2.0/Employees/{employeeId}/LeaveTypes`

### `XeroPayrollNZContracts.API.Employees.OpeningBalances`

- `list(employeeId:)`: `GET /payroll.xro/2.0/Employees/{employeeId}/OpeningBalances`
- `create(employeeId:_:_:)`: `POST /payroll.xro/2.0/Employees/{employeeId}/OpeningBalances`

### `XeroPayrollNZContracts.API.Employees.PayTemplates`

- `get(employeeId:)`: `GET /payroll.xro/2.0/Employees/{employeeId}/PayTemplates`

### `XeroPayrollNZContracts.API.Employees.PayTemplates.Earnings`

- `create(employeeId:_:_:)`: `POST /payroll.xro/2.0/Employees/{employeeId}/PayTemplates/Earnings`
- `update(employeeId:payTemplateEarningId:_:_:)`: `PUT /payroll.xro/2.0/Employees/{employeeId}/PayTemplates/Earnings/{payTemplateEarningId}`
- `delete(employeeId:payTemplateEarningId:)`: `DELETE /payroll.xro/2.0/Employees/{employeeId}/PayTemplates/Earnings/{payTemplateEarningId}`

### `XeroPayrollNZContracts.API.Employees.PaymentMethods`

- `get(employeeId:)`: `GET /payroll.xro/2.0/Employees/{employeeId}/PaymentMethods`
- `create(employeeId:_:_:)`: `POST /payroll.xro/2.0/Employees/{employeeId}/PaymentMethods`

### `XeroPayrollNZContracts.API.Employees.SalaryAndWages`

- `list(employeeId:_:)`: `GET /payroll.xro/2.0/Employees/{employeeId}/SalaryAndWages`
- `create(employeeId:_:_:)`: `POST /payroll.xro/2.0/Employees/{employeeId}/SalaryAndWages`
- `get(employeeId:salaryAndWagesId:)`: `GET /payroll.xro/2.0/Employees/{employeeId}/SalaryAndWages/{salaryAndWagesId}`
- `update(employeeId:salaryAndWagesId:_:_:)`: `PUT /payroll.xro/2.0/Employees/{employeeId}/SalaryAndWages/{salaryAndWagesId}`
- `delete(employeeId:salaryAndWagesId:)`: `DELETE /payroll.xro/2.0/Employees/{employeeId}/SalaryAndWages/{salaryAndWagesId}`

### `XeroPayrollNZContracts.API.Employees.Tax`

- `get(employeeId:)`: `GET /payroll.xro/2.0/Employees/{employeeId}/Tax`
- `update(employeeId:_:_:)`: `POST /payroll.xro/2.0/Employees/{employeeId}/Tax`

### `XeroPayrollNZContracts.API.Employees.WorkingPatterns`

- `list(employeeId:)`: `GET /payroll.xro/2.0/Employees/{employeeId}/Working-Patterns`
- `create(employeeId:_:_:)`: `POST /payroll.xro/2.0/Employees/{employeeId}/Working-Patterns`
- `get(employeeId:employeeWorkingPatternId:)`: `GET /payroll.xro/2.0/Employees/{employeeId}/Working-Patterns/{employeeWorkingPatternId}`
- `delete(employeeId:employeeWorkingPatternId:)`: `DELETE /payroll.xro/2.0/Employees/{employeeId}/Working-Patterns/{employeeWorkingPatternId}`

### `XeroPayrollNZContracts.API.LeaveTypes`

- `list(_:)`: `GET /payroll.xro/2.0/LeaveTypes`
- `create(_:_:)`: `POST /payroll.xro/2.0/LeaveTypes`
- `get(leaveTypeId:)`: `GET /payroll.xro/2.0/LeaveTypes/{leaveTypeId}`

### `XeroPayrollNZContracts.API.PayRunCalendars`

- `list(_:)`: `GET /payroll.xro/2.0/PayRunCalendars`
- `create(_:_:)`: `POST /payroll.xro/2.0/PayRunCalendars`
- `get(payrollCalendarId:)`: `GET /payroll.xro/2.0/PayRunCalendars/{payrollCalendarId}`

### `XeroPayrollNZContracts.API.PayRuns`

- `list(_:)`: `GET /payroll.xro/2.0/PayRuns`
- `create(_:_:)`: `POST /payroll.xro/2.0/PayRuns`
- `get(payRunId:)`: `GET /payroll.xro/2.0/PayRuns/{payRunId}`

### `XeroPayrollNZContracts.API.PaySlips`

- `list(_:)`: `GET /payroll.xro/2.0/PaySlips`
- `get(paySlipId:)`: `GET /payroll.xro/2.0/PaySlips/{paySlipId}`
- `update(paySlipId:_:_:)`: `PUT /payroll.xro/2.0/PaySlips/{paySlipId}`

### `XeroPayrollNZContracts.API.Reimbursements`

- `list(_:)`: `GET /payroll.xro/2.0/Reimbursements`
- `create(_:_:)`: `POST /payroll.xro/2.0/Reimbursements`
- `get(reimbursementId:)`: `GET /payroll.xro/2.0/Reimbursements/{reimbursementId}`

### `XeroPayrollNZContracts.API.Settings`

- `get()`: `GET /payroll.xro/2.0/Settings`

### `XeroPayrollNZContracts.API.Settings.TrackingCategories`

- `get()`: `GET /payroll.xro/2.0/Settings/TrackingCategories`

### `XeroPayrollNZContracts.API.StatutoryDeductions`

- `list(_:)`: `GET /payroll.xro/2.0/StatutoryDeductions`
- `get(id:)`: `GET /payroll.xro/2.0/StatutoryDeductions/{id}`

### `XeroPayrollNZContracts.API.Superannuations`

- `list(_:)`: `GET /payroll.xro/2.0/Superannuations`
- `create(_:_:)`: `POST /payroll.xro/2.0/Superannuations`
- `get(superannuationId:)`: `GET /payroll.xro/2.0/Superannuations/{superannuationId}`

### `XeroPayrollNZContracts.API.Timesheets`

- `list(_:)`: `GET /payroll.xro/2.0/Timesheets`
- `create(_:_:)`: `POST /payroll.xro/2.0/Timesheets`
- `get(timesheetId:)`: `GET /payroll.xro/2.0/Timesheets/{timesheetId}`
- `delete(timesheetId:)`: `DELETE /payroll.xro/2.0/Timesheets/{timesheetId}`
- `approve(timesheetId:_:)`: `POST /payroll.xro/2.0/Timesheets/{timesheetId}/Approve`
- `revertToDraft(timesheetId:_:)`: `POST /payroll.xro/2.0/Timesheets/{timesheetId}/RevertToDraft`

### `XeroPayrollNZContracts.API.Timesheets.Lines`

- `create(timesheetId:_:_:)`: `POST /payroll.xro/2.0/Timesheets/{timesheetId}/Lines`
- `update(timesheetId:timesheetLineId:_:_:)`: `PUT /payroll.xro/2.0/Timesheets/{timesheetId}/Lines/{timesheetLineId}`
- `delete(timesheetId:timesheetLineId:)`: `DELETE /payroll.xro/2.0/Timesheets/{timesheetId}/Lines/{timesheetLineId}`

### `XeroPayrollUKContracts.API.Benefits`

- `list(_:)`: `GET /payroll.xro/2.0/Benefits`
- `create(_:_:)`: `POST /payroll.xro/2.0/Benefits`
- `get(id:)`: `GET /payroll.xro/2.0/Benefits/{id}`

### `XeroPayrollUKContracts.API.Deductions`

- `list(_:)`: `GET /payroll.xro/2.0/Deductions`
- `create(_:_:)`: `POST /payroll.xro/2.0/Deductions`
- `get(deductionId:)`: `GET /payroll.xro/2.0/Deductions/{deductionId}`

### `XeroPayrollUKContracts.API.EarningsOrders`

- `list(_:)`: `GET /payroll.xro/2.0/EarningsOrders`
- `get(id:)`: `GET /payroll.xro/2.0/EarningsOrders/{id}`

### `XeroPayrollUKContracts.API.EarningsRates`

- `list(_:)`: `GET /payroll.xro/2.0/EarningsRates`
- `create(_:_:)`: `POST /payroll.xro/2.0/EarningsRates`
- `get(earningsRateId:)`: `GET /payroll.xro/2.0/EarningsRates/{earningsRateId}`

### `XeroPayrollUKContracts.API.Employees`

- `list(_:)`: `GET /payroll.xro/2.0/Employees`
- `create(_:_:)`: `POST /payroll.xro/2.0/Employees`
- `get(employeeId:)`: `GET /payroll.xro/2.0/Employees/{employeeId}`
- `update(employeeId:_:_:)`: `PUT /payroll.xro/2.0/Employees/{employeeId}`
- `employment(employeeId:_:_:)`: `POST /payroll.xro/2.0/Employees/{employeeId}/Employment`
- `paytemplateearnings(employeeId:_:_:)`: `POST /payroll.xro/2.0/Employees/{employeeId}/paytemplateearnings`

### `XeroPayrollUKContracts.API.Employees.Leave`

- `list(employeeId:)`: `GET /payroll.xro/2.0/Employees/{employeeId}/Leave`
- `create(employeeId:_:_:)`: `POST /payroll.xro/2.0/Employees/{employeeId}/Leave`
- `get(employeeId:leaveId:)`: `GET /payroll.xro/2.0/Employees/{employeeId}/Leave/{leaveId}`
- `update(employeeId:leaveId:_:_:)`: `PUT /payroll.xro/2.0/Employees/{employeeId}/Leave/{leaveId}`
- `delete(employeeId:leaveId:)`: `DELETE /payroll.xro/2.0/Employees/{employeeId}/Leave/{leaveId}`

### `XeroPayrollUKContracts.API.Employees.LeaveBalances`

- `list(employeeId:)`: `GET /payroll.xro/2.0/Employees/{employeeId}/LeaveBalances`

### `XeroPayrollUKContracts.API.Employees.LeavePeriods`

- `list(employeeId:_:)`: `GET /payroll.xro/2.0/Employees/{employeeId}/LeavePeriods`

### `XeroPayrollUKContracts.API.Employees.LeaveTypes`

- `list(employeeId:)`: `GET /payroll.xro/2.0/Employees/{employeeId}/LeaveTypes`
- `create(employeeId:_:_:)`: `POST /payroll.xro/2.0/Employees/{employeeId}/LeaveTypes`

### `XeroPayrollUKContracts.API.Employees.PayTemplates`

- `get(employeeId:)`: `GET /payroll.xro/2.0/Employees/{employeeId}/PayTemplates`

### `XeroPayrollUKContracts.API.Employees.PayTemplates.Earnings`

- `create(employeeId:_:_:)`: `POST /payroll.xro/2.0/Employees/{employeeId}/PayTemplates/earnings`
- `update(employeeId:payTemplateEarningId:_:_:)`: `PUT /payroll.xro/2.0/Employees/{employeeId}/PayTemplates/earnings/{payTemplateEarningId}`
- `delete(employeeId:payTemplateEarningId:)`: `DELETE /payroll.xro/2.0/Employees/{employeeId}/PayTemplates/earnings/{payTemplateEarningId}`

### `XeroPayrollUKContracts.API.Employees.PaymentMethods`

- `get(employeeId:)`: `GET /payroll.xro/2.0/Employees/{employeeId}/PaymentMethods`
- `create(employeeId:_:_:)`: `POST /payroll.xro/2.0/Employees/{employeeId}/PaymentMethods`

### `XeroPayrollUKContracts.API.Employees.SalaryAndWages`

- `list(employeeId:_:)`: `GET /payroll.xro/2.0/Employees/{employeeId}/SalaryAndWages`
- `create(employeeId:_:_:)`: `POST /payroll.xro/2.0/Employees/{employeeId}/SalaryAndWages`
- `get(employeeId:salaryAndWagesId:)`: `GET /payroll.xro/2.0/Employees/{employeeId}/SalaryAndWages/{salaryAndWagesId}`
- `update(employeeId:salaryAndWagesId:_:_:)`: `PUT /payroll.xro/2.0/Employees/{employeeId}/SalaryAndWages/{salaryAndWagesId}`
- `delete(employeeId:salaryAndWagesId:)`: `DELETE /payroll.xro/2.0/Employees/{employeeId}/SalaryAndWages/{salaryAndWagesId}`

### `XeroPayrollUKContracts.API.Employees.StatutoryLeaveBalance`

- `get(employeeId:_:)`: `GET /payroll.xro/2.0/Employees/{employeeId}/StatutoryLeaveBalance`

### `XeroPayrollUKContracts.API.Employees.Tax`

- `get(employeeId:)`: `GET /payroll.xro/2.0/Employees/{employeeId}/Tax`

### `XeroPayrollUKContracts.API.Employees.Ukopeningbalances`

- `get(employeeId:)`: `GET /payroll.xro/2.0/Employees/{employeeId}/ukopeningbalances`
- `create(employeeId:_:_:)`: `POST /payroll.xro/2.0/Employees/{employeeId}/ukopeningbalances`
- `update(employeeId:_:_:)`: `PUT /payroll.xro/2.0/Employees/{employeeId}/ukopeningbalances`

### `XeroPayrollUKContracts.API.LeaveTypes`

- `list(_:)`: `GET /payroll.xro/2.0/LeaveTypes`
- `create(_:_:)`: `POST /payroll.xro/2.0/LeaveTypes`
- `get(leaveTypeId:)`: `GET /payroll.xro/2.0/LeaveTypes/{leaveTypeId}`

### `XeroPayrollUKContracts.API.PayRunCalendars`

- `list(_:)`: `GET /payroll.xro/2.0/PayRunCalendars`
- `create(_:_:)`: `POST /payroll.xro/2.0/PayRunCalendars`
- `get(payRunCalendarId:)`: `GET /payroll.xro/2.0/PayRunCalendars/{payRunCalendarId}`

### `XeroPayrollUKContracts.API.PayRuns`

- `list(_:)`: `GET /payroll.xro/2.0/PayRuns`
- `get(payRunId:)`: `GET /payroll.xro/2.0/PayRuns/{payRunId}`

### `XeroPayrollUKContracts.API.Payslips`

- `list(_:)`: `GET /payroll.xro/2.0/Payslips`
- `get(payslipId:)`: `GET /payroll.xro/2.0/Payslips/{payslipId}`

### `XeroPayrollUKContracts.API.Reimbursements`

- `list(_:)`: `GET /payroll.xro/2.0/Reimbursements`
- `create(_:_:)`: `POST /payroll.xro/2.0/Reimbursements`
- `get(reimbursementId:)`: `GET /payroll.xro/2.0/Reimbursements/{reimbursementId}`

### `XeroPayrollUKContracts.API.Settings`

- `get()`: `GET /payroll.xro/2.0/Settings`

### `XeroPayrollUKContracts.API.Settings.TrackingCategories`

- `get()`: `GET /payroll.xro/2.0/Settings/trackingCategories`

### `XeroPayrollUKContracts.API.StatutoryLeaves.Sick`

- `create(_:_:)`: `POST /payroll.xro/2.0/StatutoryLeaves/Sick`
- `get(statutorySickLeaveId:)`: `GET /payroll.xro/2.0/StatutoryLeaves/Sick/{statutorySickLeaveId}`

### `XeroPayrollUKContracts.API.StatutoryLeaves.Summary`

- `list(employeeId:_:)`: `GET /payroll.xro/2.0/StatutoryLeaves/Summary/{employeeId}`

### `XeroPayrollUKContracts.API.Timesheets`

- `list(_:)`: `GET /payroll.xro/2.0/Timesheets`
- `create(_:_:)`: `POST /payroll.xro/2.0/Timesheets`
- `get(timesheetId:)`: `GET /payroll.xro/2.0/Timesheets/{timesheetId}`
- `delete(timesheetId:)`: `DELETE /payroll.xro/2.0/Timesheets/{timesheetId}`
- `approve(timesheetId:_:)`: `POST /payroll.xro/2.0/Timesheets/{timesheetId}/Approve`
- `revertToDraft(timesheetId:_:)`: `POST /payroll.xro/2.0/Timesheets/{timesheetId}/RevertToDraft`

### `XeroPayrollUKContracts.API.Timesheets.Lines`

- `create(timesheetId:_:_:)`: `POST /payroll.xro/2.0/Timesheets/{timesheetId}/Lines`
- `update(timesheetId:timesheetLineId:_:_:)`: `PUT /payroll.xro/2.0/Timesheets/{timesheetId}/Lines/{timesheetLineId}`
- `delete(timesheetId:timesheetLineId:)`: `DELETE /payroll.xro/2.0/Timesheets/{timesheetId}/Lines/{timesheetLineId}`

### `XeroProjectsContracts.API.Projects`

- `list(_:)`: `GET /projects.xro/2.0/Projects`
- `create(_:_:)`: `POST /projects.xro/2.0/Projects`
- `get(projectId:)`: `GET /projects.xro/2.0/Projects/{projectId}`
- `update(projectId:_:_:)`: `PUT /projects.xro/2.0/Projects/{projectId}`
- `updateProjectId(projectId:_:_:)`: `PATCH /projects.xro/2.0/Projects/{projectId}`

### `XeroProjectsContracts.API.Projects.Tasks`

- `list(projectId:_:)`: `GET /projects.xro/2.0/Projects/{projectId}/Tasks`
- `create(projectId:_:_:)`: `POST /projects.xro/2.0/Projects/{projectId}/Tasks`
- `get(projectId:taskId:)`: `GET /projects.xro/2.0/Projects/{projectId}/Tasks/{taskId}`
- `update(projectId:taskId:_:_:)`: `PUT /projects.xro/2.0/Projects/{projectId}/Tasks/{taskId}`
- `delete(projectId:taskId:)`: `DELETE /projects.xro/2.0/Projects/{projectId}/Tasks/{taskId}`

### `XeroProjectsContracts.API.Projects.Time`

- `list(projectId:_:)`: `GET /projects.xro/2.0/Projects/{projectId}/Time`
- `create(projectId:_:_:)`: `POST /projects.xro/2.0/Projects/{projectId}/Time`
- `get(projectId:timeEntryId:)`: `GET /projects.xro/2.0/Projects/{projectId}/Time/{timeEntryId}`
- `update(projectId:timeEntryId:_:_:)`: `PUT /projects.xro/2.0/Projects/{projectId}/Time/{timeEntryId}`
- `delete(projectId:timeEntryId:)`: `DELETE /projects.xro/2.0/Projects/{projectId}/Time/{timeEntryId}`

### `XeroProjectsContracts.API.ProjectsUsers`

- `list(_:)`: `GET /projects.xro/2.0/ProjectsUsers`

## Laws

- `Xero.Account.Data.API.Laws.reads(_:)`
- `Xero.Accounting.API.Laws.reads(_:)`
- `Xero.App.Store.API.Laws.reads(_:)`
- `Xero.Assets.API.Laws.reads(_:)`
- `Xero.Bank.Feeds.API.Laws.reads(_:)`
- `Xero.Bank.Feeds.V2.API.Laws.reads(_:)`
- `Xero.Files.API.Laws.reads(_:)`
- `Xero.Finance.API.Laws.reads(_:)`
- `Xero.Identity.API.Laws.reads(_:)`
- `Xero.Payroll.AU.API.Laws.reads(_:)`
- `Xero.Payroll.AU.V2.API.Laws.reads(_:)`
- `Xero.Payroll.NZ.API.Laws.reads(_:)`
- `Xero.Payroll.UK.API.Laws.reads(_:)`
- `Xero.Projects.API.Laws.reads(_:)`

## Left out

- The sign-in with OAuth 2.0: getting and refreshing the access token is the caller's, and the client takes the token.
- The check of a webhook's signature (`x-xero-signature`).
- Dates that Xero writes as `/Date(1573621523465+0000)/` are texts, as sent. The same holds for dates without a time
  zone where the description calls them date-times: the text is kept and `value` is `nil`.

## Notice

The descriptions in `Tests/Fixtures` are Xero's, under the MIT License, which stands beside them, and keep that
licence. Our AGPL and commercial licence cover only what we add. This package is independent of Xero and not
affiliated with it.
