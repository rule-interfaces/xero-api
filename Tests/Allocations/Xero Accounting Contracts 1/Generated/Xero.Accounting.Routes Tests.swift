#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Xero_Accounting_Contracts_1

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("XeroAccountingContracts1.Accounts.Attachments.List.route", expected: 3) { Benchmark.consume(XeroAccountingContracts1.Accounts.Attachments.List.route) }
            Self.record("XeroAccountingContracts1.Accounts.Attachments.GetAccountIdAttachmentId.route", expected: 3) {
                Benchmark.consume(XeroAccountingContracts1.Accounts.Attachments.GetAccountIdAttachmentId.route)
            }
            Self.record("XeroAccountingContracts1.Accounts.Attachments.GetAccountIdFileName.route", expected: 3) {
                Benchmark.consume(XeroAccountingContracts1.Accounts.Attachments.GetAccountIdFileName.route)
            }
            Self.record("XeroAccountingContracts1.Accounts.Attachments.Update.route", expected: 3) { Benchmark.consume(XeroAccountingContracts1.Accounts.Attachments.Update.route) }
            Self.record("XeroAccountingContracts1.Accounts.Attachments.Create.route", expected: 3) { Benchmark.consume(XeroAccountingContracts1.Accounts.Attachments.Create.route) }
            Self.record("XeroAccountingContracts1.Accounts.List.route", expected: 2) { Benchmark.consume(XeroAccountingContracts1.Accounts.List.route) }
            Self.record("XeroAccountingContracts1.Accounts.Create.route", expected: 2) { Benchmark.consume(XeroAccountingContracts1.Accounts.Create.route) }
            Self.record("XeroAccountingContracts1.Accounts.Get.route", expected: 2) { Benchmark.consume(XeroAccountingContracts1.Accounts.Get.route) }
            Self.record("XeroAccountingContracts1.Accounts.Update.route", expected: 2) { Benchmark.consume(XeroAccountingContracts1.Accounts.Update.route) }
            Self.record("XeroAccountingContracts1.Accounts.Delete.route", expected: 2) { Benchmark.consume(XeroAccountingContracts1.Accounts.Delete.route) }
            Self.record("XeroAccountingContracts1.BatchPayments.History.List.route", expected: 3) { Benchmark.consume(XeroAccountingContracts1.BatchPayments.History.List.route) }
            Self.record("XeroAccountingContracts1.BatchPayments.History.Create.route", expected: 3) { Benchmark.consume(XeroAccountingContracts1.BatchPayments.History.Create.route) }
            Self.record("XeroAccountingContracts1.BatchPayments.List.route", expected: 2) { Benchmark.consume(XeroAccountingContracts1.BatchPayments.List.route) }
            Self.record("XeroAccountingContracts1.BatchPayments.DeleteHeaders.route", expected: 2) { Benchmark.consume(XeroAccountingContracts1.BatchPayments.DeleteHeaders.route) }
            Self.record("XeroAccountingContracts1.BatchPayments.Create.route", expected: 2) { Benchmark.consume(XeroAccountingContracts1.BatchPayments.Create.route) }
            Self.record("XeroAccountingContracts1.BatchPayments.Get.route", expected: 2) { Benchmark.consume(XeroAccountingContracts1.BatchPayments.Get.route) }
            Self.record("XeroAccountingContracts1.BatchPayments.DeleteBatchPaymentId.route", expected: 2) { Benchmark.consume(XeroAccountingContracts1.BatchPayments.DeleteBatchPaymentId.route) }
            Self.record("XeroAccountingContracts1.BankTransactions.Attachments.List.route", expected: 4) { Benchmark.consume(XeroAccountingContracts1.BankTransactions.Attachments.List.route) }
            Self.record("XeroAccountingContracts1.BankTransactions.Attachments.GetBankTransactionIdAttachmentId.route", expected: 4) {
                Benchmark.consume(XeroAccountingContracts1.BankTransactions.Attachments.GetBankTransactionIdAttachmentId.route)
            }
            Self.record("XeroAccountingContracts1.BankTransactions.Attachments.GetBankTransactionIdFileName.route", expected: 4) {
                Benchmark.consume(XeroAccountingContracts1.BankTransactions.Attachments.GetBankTransactionIdFileName.route)
            }
            Self.record("XeroAccountingContracts1.BankTransactions.Attachments.Update.route", expected: 4) { Benchmark.consume(XeroAccountingContracts1.BankTransactions.Attachments.Update.route) }
            Self.record("XeroAccountingContracts1.BankTransactions.Attachments.Create.route", expected: 4) { Benchmark.consume(XeroAccountingContracts1.BankTransactions.Attachments.Create.route) }
            Self.record("XeroAccountingContracts1.BankTransactions.History.List.route", expected: 4) { Benchmark.consume(XeroAccountingContracts1.BankTransactions.History.List.route) }
            Self.record("XeroAccountingContracts1.BankTransactions.History.Create.route", expected: 4) { Benchmark.consume(XeroAccountingContracts1.BankTransactions.History.Create.route) }
            Self.record("XeroAccountingContracts1.BankTransactions.List.route", expected: 3) { Benchmark.consume(XeroAccountingContracts1.BankTransactions.List.route) }
            Self.record("XeroAccountingContracts1.BankTransactions.UpdateOrCreate.route", expected: 3) { Benchmark.consume(XeroAccountingContracts1.BankTransactions.UpdateOrCreate.route) }
            Self.record("XeroAccountingContracts1.BankTransactions.Create.route", expected: 3) { Benchmark.consume(XeroAccountingContracts1.BankTransactions.Create.route) }
            Self.record("XeroAccountingContracts1.BankTransactions.Get.route", expected: 3) { Benchmark.consume(XeroAccountingContracts1.BankTransactions.Get.route) }
            Self.record("XeroAccountingContracts1.BankTransactions.Update.route", expected: 3) { Benchmark.consume(XeroAccountingContracts1.BankTransactions.Update.route) }
            Self.record("XeroAccountingContracts1.BankTransfers.Attachments.List.route", expected: 3) { Benchmark.consume(XeroAccountingContracts1.BankTransfers.Attachments.List.route) }
            Self.record("XeroAccountingContracts1.BankTransfers.Attachments.GetBankTransferIdAttachmentId.route", expected: 3) {
                Benchmark.consume(XeroAccountingContracts1.BankTransfers.Attachments.GetBankTransferIdAttachmentId.route)
            }
            Self.record("XeroAccountingContracts1.BankTransfers.Attachments.GetBankTransferIdFileName.route", expected: 3) {
                Benchmark.consume(XeroAccountingContracts1.BankTransfers.Attachments.GetBankTransferIdFileName.route)
            }
            Self.record("XeroAccountingContracts1.BankTransfers.Attachments.Update.route", expected: 3) { Benchmark.consume(XeroAccountingContracts1.BankTransfers.Attachments.Update.route) }
            Self.record("XeroAccountingContracts1.BankTransfers.Attachments.Create.route", expected: 3) { Benchmark.consume(XeroAccountingContracts1.BankTransfers.Attachments.Create.route) }
            Self.record("XeroAccountingContracts1.BankTransfers.History.List.route", expected: 3) { Benchmark.consume(XeroAccountingContracts1.BankTransfers.History.List.route) }
            Self.record("XeroAccountingContracts1.BankTransfers.History.Create.route", expected: 3) { Benchmark.consume(XeroAccountingContracts1.BankTransfers.History.Create.route) }
            Self.record("XeroAccountingContracts1.BankTransfers.List.route", expected: 2) { Benchmark.consume(XeroAccountingContracts1.BankTransfers.List.route) }
            Self.record("XeroAccountingContracts1.BankTransfers.DeleteQuery.route", expected: 2) { Benchmark.consume(XeroAccountingContracts1.BankTransfers.DeleteQuery.route) }
            Self.record("XeroAccountingContracts1.BankTransfers.Create.route", expected: 2) { Benchmark.consume(XeroAccountingContracts1.BankTransfers.Create.route) }
            Self.record("XeroAccountingContracts1.BankTransfers.Get.route", expected: 2) { Benchmark.consume(XeroAccountingContracts1.BankTransfers.Get.route) }
            Self.record("XeroAccountingContracts1.BankTransfers.DeleteBankTransferId.route", expected: 2) { Benchmark.consume(XeroAccountingContracts1.BankTransfers.DeleteBankTransferId.route) }
            Self.record("XeroAccountingContracts1.BrandingThemes.PaymentServices.List.route", expected: 3) { Benchmark.consume(XeroAccountingContracts1.BrandingThemes.PaymentServices.List.route) }
            Self.record("XeroAccountingContracts1.BrandingThemes.PaymentServices.Create.route", expected: 3) {
                Benchmark.consume(XeroAccountingContracts1.BrandingThemes.PaymentServices.Create.route)
            }
            Self.record("XeroAccountingContracts1.BrandingThemes.List.route", expected: 2) { Benchmark.consume(XeroAccountingContracts1.BrandingThemes.List.route) }
            Self.record("XeroAccountingContracts1.BrandingThemes.Get.route", expected: 2) { Benchmark.consume(XeroAccountingContracts1.BrandingThemes.Get.route) }
            Self.record("XeroAccountingContracts1.Budgets.List.route", expected: 2) { Benchmark.consume(XeroAccountingContracts1.Budgets.List.route) }
            Self.record("XeroAccountingContracts1.Budgets.Get.route", expected: 2) { Benchmark.consume(XeroAccountingContracts1.Budgets.Get.route) }
            Self.record("XeroAccountingContracts1.Contacts.Attachments.List.route", expected: 3) { Benchmark.consume(XeroAccountingContracts1.Contacts.Attachments.List.route) }
            Self.record("XeroAccountingContracts1.Contacts.Attachments.GetContactIdAttachmentId.route", expected: 3) {
                Benchmark.consume(XeroAccountingContracts1.Contacts.Attachments.GetContactIdAttachmentId.route)
            }
            Self.record("XeroAccountingContracts1.Contacts.Attachments.GetContactIdFileName.route", expected: 3) {
                Benchmark.consume(XeroAccountingContracts1.Contacts.Attachments.GetContactIdFileName.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("XeroAccountingContracts1.Contacts.Attachments.Update.route", expected: 3) { Benchmark.consume(XeroAccountingContracts1.Contacts.Attachments.Update.route) }
            Self.record("XeroAccountingContracts1.Contacts.Attachments.Create.route", expected: 3) { Benchmark.consume(XeroAccountingContracts1.Contacts.Attachments.Create.route) }
            Self.record("XeroAccountingContracts1.Contacts.CISSettings.Get.route", expected: 3) { Benchmark.consume(XeroAccountingContracts1.Contacts.CISSettings.Get.route) }
            Self.record("XeroAccountingContracts1.Contacts.History.List.route", expected: 3) { Benchmark.consume(XeroAccountingContracts1.Contacts.History.List.route) }
            Self.record("XeroAccountingContracts1.Contacts.History.Create.route", expected: 3) { Benchmark.consume(XeroAccountingContracts1.Contacts.History.Create.route) }
            Self.record("XeroAccountingContracts1.Contacts.List.route", expected: 2) { Benchmark.consume(XeroAccountingContracts1.Contacts.List.route) }
            Self.record("XeroAccountingContracts1.Contacts.UpdateOrCreate.route", expected: 2) { Benchmark.consume(XeroAccountingContracts1.Contacts.UpdateOrCreate.route) }
            Self.record("XeroAccountingContracts1.Contacts.Create.route", expected: 2) { Benchmark.consume(XeroAccountingContracts1.Contacts.Create.route) }
            Self.record("XeroAccountingContracts1.Contacts.GetContactNumber.route", expected: 2) { Benchmark.consume(XeroAccountingContracts1.Contacts.GetContactNumber.route) }
            Self.record("XeroAccountingContracts1.Contacts.GetContactId.route", expected: 2) { Benchmark.consume(XeroAccountingContracts1.Contacts.GetContactId.route) }
            Self.record("XeroAccountingContracts1.Contacts.Update.route", expected: 2) { Benchmark.consume(XeroAccountingContracts1.Contacts.Update.route) }
            Self.record("XeroAccountingContracts1.ContactGroups.Contacts.Create.route", expected: 3) { Benchmark.consume(XeroAccountingContracts1.ContactGroups.Contacts.Create.route) }
            Self.record("XeroAccountingContracts1.ContactGroups.Contacts.DeleteContactGroupId.route", expected: 3) {
                Benchmark.consume(XeroAccountingContracts1.ContactGroups.Contacts.DeleteContactGroupId.route)
            }
            Self.record("XeroAccountingContracts1.ContactGroups.Contacts.DeleteContactGroupIdContactId.route", expected: 3) {
                Benchmark.consume(XeroAccountingContracts1.ContactGroups.Contacts.DeleteContactGroupIdContactId.route)
            }
            Self.record("XeroAccountingContracts1.ContactGroups.List.route", expected: 2) { Benchmark.consume(XeroAccountingContracts1.ContactGroups.List.route) }
            Self.record("XeroAccountingContracts1.ContactGroups.Create.route", expected: 2) { Benchmark.consume(XeroAccountingContracts1.ContactGroups.Create.route) }
            Self.record("XeroAccountingContracts1.ContactGroups.Get.route", expected: 2) { Benchmark.consume(XeroAccountingContracts1.ContactGroups.Get.route) }
            Self.record("XeroAccountingContracts1.ContactGroups.Update.route", expected: 2) { Benchmark.consume(XeroAccountingContracts1.ContactGroups.Update.route) }
            Self.record("XeroAccountingContracts1.CreditNotes.Attachments.List.route", expected: 3) { Benchmark.consume(XeroAccountingContracts1.CreditNotes.Attachments.List.route) }
            Self.record("XeroAccountingContracts1.CreditNotes.Attachments.GetCreditNoteIdAttachmentId.route", expected: 3) {
                Benchmark.consume(XeroAccountingContracts1.CreditNotes.Attachments.GetCreditNoteIdAttachmentId.route)
            }
            Self.record("XeroAccountingContracts1.CreditNotes.Attachments.GetCreditNoteIdFileName.route", expected: 3) {
                Benchmark.consume(XeroAccountingContracts1.CreditNotes.Attachments.GetCreditNoteIdFileName.route)
            }
            Self.record("XeroAccountingContracts1.CreditNotes.Attachments.Update.route", expected: 3) { Benchmark.consume(XeroAccountingContracts1.CreditNotes.Attachments.Update.route) }
            Self.record("XeroAccountingContracts1.CreditNotes.Attachments.Create.route", expected: 3) { Benchmark.consume(XeroAccountingContracts1.CreditNotes.Attachments.Create.route) }
            Self.record("XeroAccountingContracts1.CreditNotes.Pdf.Get.route", expected: 3) { Benchmark.consume(XeroAccountingContracts1.CreditNotes.Pdf.Get.route) }
            Self.record("XeroAccountingContracts1.CreditNotes.Allocations.Create.route", expected: 3) { Benchmark.consume(XeroAccountingContracts1.CreditNotes.Allocations.Create.route) }
            Self.record("XeroAccountingContracts1.CreditNotes.Allocations.Delete.route", expected: 3) { Benchmark.consume(XeroAccountingContracts1.CreditNotes.Allocations.Delete.route) }
            Self.record("XeroAccountingContracts1.CreditNotes.History.List.route", expected: 3) { Benchmark.consume(XeroAccountingContracts1.CreditNotes.History.List.route) }
            Self.record("XeroAccountingContracts1.CreditNotes.History.Create.route", expected: 3) { Benchmark.consume(XeroAccountingContracts1.CreditNotes.History.Create.route) }
            Self.record("XeroAccountingContracts1.CreditNotes.List.route", expected: 2) { Benchmark.consume(XeroAccountingContracts1.CreditNotes.List.route) }
            Self.record("XeroAccountingContracts1.CreditNotes.UpdateOrCreate.route", expected: 2) { Benchmark.consume(XeroAccountingContracts1.CreditNotes.UpdateOrCreate.route) }
            Self.record("XeroAccountingContracts1.CreditNotes.Create.route", expected: 2) { Benchmark.consume(XeroAccountingContracts1.CreditNotes.Create.route) }
            Self.record("XeroAccountingContracts1.CreditNotes.Get.route", expected: 2) { Benchmark.consume(XeroAccountingContracts1.CreditNotes.Get.route) }
            Self.record("XeroAccountingContracts1.CreditNotes.Update.route", expected: 2) { Benchmark.consume(XeroAccountingContracts1.CreditNotes.Update.route) }
            Self.record("XeroAccountingContracts1.Currencies.List.route", expected: 2) { Benchmark.consume(XeroAccountingContracts1.Currencies.List.route) }
            Self.record("XeroAccountingContracts1.Currencies.Create.route", expected: 2) { Benchmark.consume(XeroAccountingContracts1.Currencies.Create.route) }
            Self.record("XeroAccountingContracts1.ExpenseClaims.History.List.route", expected: 3) { Benchmark.consume(XeroAccountingContracts1.ExpenseClaims.History.List.route) }
            Self.record("XeroAccountingContracts1.ExpenseClaims.History.Create.route", expected: 3) { Benchmark.consume(XeroAccountingContracts1.ExpenseClaims.History.Create.route) }
            Self.record("XeroAccountingContracts1.ExpenseClaims.List.route", expected: 2) { Benchmark.consume(XeroAccountingContracts1.ExpenseClaims.List.route) }
            Self.record("XeroAccountingContracts1.ExpenseClaims.Create.route", expected: 2) { Benchmark.consume(XeroAccountingContracts1.ExpenseClaims.Create.route) }
            Self.record("XeroAccountingContracts1.ExpenseClaims.Get.route", expected: 2) { Benchmark.consume(XeroAccountingContracts1.ExpenseClaims.Get.route) }
            Self.record("XeroAccountingContracts1.ExpenseClaims.Update.route", expected: 2) { Benchmark.consume(XeroAccountingContracts1.ExpenseClaims.Update.route) }
            Self.record("XeroAccountingContracts1.Invoices.Pdf.Get.route", expected: 3) { Benchmark.consume(XeroAccountingContracts1.Invoices.Pdf.Get.route) }
            Self.record("XeroAccountingContracts1.Invoices.Attachments.List.route", expected: 3) { Benchmark.consume(XeroAccountingContracts1.Invoices.Attachments.List.route) }
            Self.record("XeroAccountingContracts1.Invoices.Attachments.GetInvoiceIdAttachmentId.route", expected: 3) {
                Benchmark.consume(XeroAccountingContracts1.Invoices.Attachments.GetInvoiceIdAttachmentId.route)
            }
            Self.record("XeroAccountingContracts1.Invoices.Attachments.GetInvoiceIdFileName.route", expected: 3) {
                Benchmark.consume(XeroAccountingContracts1.Invoices.Attachments.GetInvoiceIdFileName.route)
            }
            Self.record("XeroAccountingContracts1.Invoices.Attachments.Update.route", expected: 3) { Benchmark.consume(XeroAccountingContracts1.Invoices.Attachments.Update.route) }
            Self.record("XeroAccountingContracts1.Invoices.Attachments.Create.route", expected: 3) { Benchmark.consume(XeroAccountingContracts1.Invoices.Attachments.Create.route) }
            Self.record("XeroAccountingContracts1.Invoices.OnlineInvoice.Get.route", expected: 3) { Benchmark.consume(XeroAccountingContracts1.Invoices.OnlineInvoice.Get.route) }
            Self.record("XeroAccountingContracts1.Invoices.History.List.route", expected: 3) { Benchmark.consume(XeroAccountingContracts1.Invoices.History.List.route) }
            Self.record("XeroAccountingContracts1.Invoices.History.Create.route", expected: 3) { Benchmark.consume(XeroAccountingContracts1.Invoices.History.Create.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("XeroAccountingContracts1.Invoices.List.route", expected: 2) { Benchmark.consume(XeroAccountingContracts1.Invoices.List.route) }
            Self.record("XeroAccountingContracts1.Invoices.UpdateOrCreate.route", expected: 2) { Benchmark.consume(XeroAccountingContracts1.Invoices.UpdateOrCreate.route) }
            Self.record("XeroAccountingContracts1.Invoices.Create.route", expected: 2) { Benchmark.consume(XeroAccountingContracts1.Invoices.Create.route) }
            Self.record("XeroAccountingContracts1.Invoices.Get.route", expected: 2) { Benchmark.consume(XeroAccountingContracts1.Invoices.Get.route) }
            Self.record("XeroAccountingContracts1.Invoices.Update.route", expected: 2) { Benchmark.consume(XeroAccountingContracts1.Invoices.Update.route) }
            Self.record("XeroAccountingContracts1.Invoices.Email.route", expected: 3) { Benchmark.consume(XeroAccountingContracts1.Invoices.Email.route) }
            Self.record("XeroAccountingContracts1.InvoiceReminders.Settings.Get.route", expected: 3) { Benchmark.consume(XeroAccountingContracts1.InvoiceReminders.Settings.Get.route) }
            Self.record("XeroAccountingContracts1.Items.History.List.route", expected: 3) { Benchmark.consume(XeroAccountingContracts1.Items.History.List.route) }
            Self.record("XeroAccountingContracts1.Items.History.Create.route", expected: 3) { Benchmark.consume(XeroAccountingContracts1.Items.History.Create.route) }
            Self.record("XeroAccountingContracts1.Items.List.route", expected: 2) { Benchmark.consume(XeroAccountingContracts1.Items.List.route) }
            Self.record("XeroAccountingContracts1.Items.UpdateOrCreate.route", expected: 2) { Benchmark.consume(XeroAccountingContracts1.Items.UpdateOrCreate.route) }
            Self.record("XeroAccountingContracts1.Items.Create.route", expected: 2) { Benchmark.consume(XeroAccountingContracts1.Items.Create.route) }
            Self.record("XeroAccountingContracts1.Items.Get.route", expected: 2) { Benchmark.consume(XeroAccountingContracts1.Items.Get.route) }
            Self.record("XeroAccountingContracts1.Items.Update.route", expected: 2) { Benchmark.consume(XeroAccountingContracts1.Items.Update.route) }
            Self.record("XeroAccountingContracts1.Items.Delete.route", expected: 2) { Benchmark.consume(XeroAccountingContracts1.Items.Delete.route) }
        }
    }
#endif
