#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Xero_Accounting_Contracts_2

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("XeroAccountingContracts2.Journals.List.route", expected: 2) { Benchmark.consume(XeroAccountingContracts2.Journals.List.route) }
            Self.record("XeroAccountingContracts2.Journals.GetJournalId.route", expected: 2) { Benchmark.consume(XeroAccountingContracts2.Journals.GetJournalId.route) }
            Self.record("XeroAccountingContracts2.Journals.GetJournalNumber.route", expected: 2) { Benchmark.consume(XeroAccountingContracts2.Journals.GetJournalNumber.route) }
            Self.record("XeroAccountingContracts2.LinkedTransactions.List.route", expected: 3) { Benchmark.consume(XeroAccountingContracts2.LinkedTransactions.List.route) }
            Self.record("XeroAccountingContracts2.LinkedTransactions.Create.route", expected: 3) { Benchmark.consume(XeroAccountingContracts2.LinkedTransactions.Create.route) }
            Self.record("XeroAccountingContracts2.LinkedTransactions.Get.route", expected: 3) { Benchmark.consume(XeroAccountingContracts2.LinkedTransactions.Get.route) }
            Self.record("XeroAccountingContracts2.LinkedTransactions.Update.route", expected: 3) { Benchmark.consume(XeroAccountingContracts2.LinkedTransactions.Update.route) }
            Self.record("XeroAccountingContracts2.LinkedTransactions.Delete.route", expected: 3) { Benchmark.consume(XeroAccountingContracts2.LinkedTransactions.Delete.route) }
            Self.record("XeroAccountingContracts2.ManualJournals.Attachments.List.route", expected: 3) { Benchmark.consume(XeroAccountingContracts2.ManualJournals.Attachments.List.route) }
            Self.record("XeroAccountingContracts2.ManualJournals.Attachments.GetManualJournalIdAttachmentId.route", expected: 3) {
                Benchmark.consume(XeroAccountingContracts2.ManualJournals.Attachments.GetManualJournalIdAttachmentId.route)
            }
            Self.record("XeroAccountingContracts2.ManualJournals.Attachments.GetManualJournalIdFileName.route", expected: 3) {
                Benchmark.consume(XeroAccountingContracts2.ManualJournals.Attachments.GetManualJournalIdFileName.route)
            }
            Self.record("XeroAccountingContracts2.ManualJournals.Attachments.Update.route", expected: 3) { Benchmark.consume(XeroAccountingContracts2.ManualJournals.Attachments.Update.route) }
            Self.record("XeroAccountingContracts2.ManualJournals.Attachments.Create.route", expected: 3) { Benchmark.consume(XeroAccountingContracts2.ManualJournals.Attachments.Create.route) }
            Self.record("XeroAccountingContracts2.ManualJournals.History.List.route", expected: 3) { Benchmark.consume(XeroAccountingContracts2.ManualJournals.History.List.route) }
            Self.record("XeroAccountingContracts2.ManualJournals.History.Create.route", expected: 3) { Benchmark.consume(XeroAccountingContracts2.ManualJournals.History.Create.route) }
            Self.record("XeroAccountingContracts2.ManualJournals.List.route", expected: 2) { Benchmark.consume(XeroAccountingContracts2.ManualJournals.List.route) }
            Self.record("XeroAccountingContracts2.ManualJournals.UpdateOrCreate.route", expected: 2) { Benchmark.consume(XeroAccountingContracts2.ManualJournals.UpdateOrCreate.route) }
            Self.record("XeroAccountingContracts2.ManualJournals.Create.route", expected: 2) { Benchmark.consume(XeroAccountingContracts2.ManualJournals.Create.route) }
            Self.record("XeroAccountingContracts2.ManualJournals.Get.route", expected: 2) { Benchmark.consume(XeroAccountingContracts2.ManualJournals.Get.route) }
            Self.record("XeroAccountingContracts2.ManualJournals.Update.route", expected: 2) { Benchmark.consume(XeroAccountingContracts2.ManualJournals.Update.route) }
            Self.record("XeroAccountingContracts2.Organisation.Actions.List.route", expected: 2) { Benchmark.consume(XeroAccountingContracts2.Organisation.Actions.List.route) }
            Self.record("XeroAccountingContracts2.Organisation.CISSettings.Get.route", expected: 3) { Benchmark.consume(XeroAccountingContracts2.Organisation.CISSettings.Get.route) }
            Self.record("XeroAccountingContracts2.Organisation.Get.route", expected: 2) { Benchmark.consume(XeroAccountingContracts2.Organisation.Get.route) }
            Self.record("XeroAccountingContracts2.Overpayments.Allocations.Create.route", expected: 3) { Benchmark.consume(XeroAccountingContracts2.Overpayments.Allocations.Create.route) }
            Self.record("XeroAccountingContracts2.Overpayments.Allocations.Delete.route", expected: 3) { Benchmark.consume(XeroAccountingContracts2.Overpayments.Allocations.Delete.route) }
            Self.record("XeroAccountingContracts2.Overpayments.History.List.route", expected: 3) { Benchmark.consume(XeroAccountingContracts2.Overpayments.History.List.route) }
            Self.record("XeroAccountingContracts2.Overpayments.History.Create.route", expected: 3) { Benchmark.consume(XeroAccountingContracts2.Overpayments.History.Create.route) }
            Self.record("XeroAccountingContracts2.Overpayments.List.route", expected: 2) { Benchmark.consume(XeroAccountingContracts2.Overpayments.List.route) }
            Self.record("XeroAccountingContracts2.Overpayments.Get.route", expected: 2) { Benchmark.consume(XeroAccountingContracts2.Overpayments.Get.route) }
            Self.record("XeroAccountingContracts2.Payments.History.List.route", expected: 3) { Benchmark.consume(XeroAccountingContracts2.Payments.History.List.route) }
            Self.record("XeroAccountingContracts2.Payments.History.Create.route", expected: 3) { Benchmark.consume(XeroAccountingContracts2.Payments.History.Create.route) }
            Self.record("XeroAccountingContracts2.Payments.List.route", expected: 2) { Benchmark.consume(XeroAccountingContracts2.Payments.List.route) }
            Self.record("XeroAccountingContracts2.Payments.CreateHeaders.route", expected: 2) { Benchmark.consume(XeroAccountingContracts2.Payments.CreateHeaders.route) }
            Self.record("XeroAccountingContracts2.Payments.CreateQuery.route", expected: 2) { Benchmark.consume(XeroAccountingContracts2.Payments.CreateQuery.route) }
            Self.record("XeroAccountingContracts2.Payments.Get.route", expected: 2) { Benchmark.consume(XeroAccountingContracts2.Payments.Get.route) }
            Self.record("XeroAccountingContracts2.Payments.Delete.route", expected: 2) { Benchmark.consume(XeroAccountingContracts2.Payments.Delete.route) }
            Self.record("XeroAccountingContracts2.PaymentServices.List.route", expected: 2) { Benchmark.consume(XeroAccountingContracts2.PaymentServices.List.route) }
            Self.record("XeroAccountingContracts2.PaymentServices.Create.route", expected: 2) { Benchmark.consume(XeroAccountingContracts2.PaymentServices.Create.route) }
            Self.record("XeroAccountingContracts2.Prepayments.Allocations.Create.route", expected: 3) { Benchmark.consume(XeroAccountingContracts2.Prepayments.Allocations.Create.route) }
            Self.record("XeroAccountingContracts2.Prepayments.Allocations.Delete.route", expected: 3) { Benchmark.consume(XeroAccountingContracts2.Prepayments.Allocations.Delete.route) }
            Self.record("XeroAccountingContracts2.Prepayments.History.List.route", expected: 3) { Benchmark.consume(XeroAccountingContracts2.Prepayments.History.List.route) }
            Self.record("XeroAccountingContracts2.Prepayments.History.Create.route", expected: 3) { Benchmark.consume(XeroAccountingContracts2.Prepayments.History.Create.route) }
            Self.record("XeroAccountingContracts2.Prepayments.List.route", expected: 2) { Benchmark.consume(XeroAccountingContracts2.Prepayments.List.route) }
            Self.record("XeroAccountingContracts2.Prepayments.Get.route", expected: 2) { Benchmark.consume(XeroAccountingContracts2.Prepayments.Get.route) }
            Self.record("XeroAccountingContracts2.PurchaseOrders.Pdf.Get.route", expected: 3) { Benchmark.consume(XeroAccountingContracts2.PurchaseOrders.Pdf.Get.route) }
            Self.record("XeroAccountingContracts2.PurchaseOrders.History.List.route", expected: 3) { Benchmark.consume(XeroAccountingContracts2.PurchaseOrders.History.List.route) }
            Self.record("XeroAccountingContracts2.PurchaseOrders.History.Create.route", expected: 3) { Benchmark.consume(XeroAccountingContracts2.PurchaseOrders.History.Create.route) }
            Self.record("XeroAccountingContracts2.PurchaseOrders.Attachments.List.route", expected: 3) { Benchmark.consume(XeroAccountingContracts2.PurchaseOrders.Attachments.List.route) }
            Self.record("XeroAccountingContracts2.PurchaseOrders.Attachments.GetPurchaseOrderIdAttachmentId.route", expected: 3) {
                Benchmark.consume(XeroAccountingContracts2.PurchaseOrders.Attachments.GetPurchaseOrderIdAttachmentId.route)
            }
            Self.record("XeroAccountingContracts2.PurchaseOrders.Attachments.GetPurchaseOrderIdFileName.route", expected: 3) {
                Benchmark.consume(XeroAccountingContracts2.PurchaseOrders.Attachments.GetPurchaseOrderIdFileName.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("XeroAccountingContracts2.PurchaseOrders.Attachments.Update.route", expected: 3) { Benchmark.consume(XeroAccountingContracts2.PurchaseOrders.Attachments.Update.route) }
            Self.record("XeroAccountingContracts2.PurchaseOrders.Attachments.Create.route", expected: 3) { Benchmark.consume(XeroAccountingContracts2.PurchaseOrders.Attachments.Create.route) }
            Self.record("XeroAccountingContracts2.PurchaseOrders.List.route", expected: 2) { Benchmark.consume(XeroAccountingContracts2.PurchaseOrders.List.route) }
            Self.record("XeroAccountingContracts2.PurchaseOrders.UpdateOrCreate.route", expected: 2) { Benchmark.consume(XeroAccountingContracts2.PurchaseOrders.UpdateOrCreate.route) }
            Self.record("XeroAccountingContracts2.PurchaseOrders.Create.route", expected: 2) { Benchmark.consume(XeroAccountingContracts2.PurchaseOrders.Create.route) }
            Self.record("XeroAccountingContracts2.PurchaseOrders.GetPurchaseOrderId.route", expected: 2) { Benchmark.consume(XeroAccountingContracts2.PurchaseOrders.GetPurchaseOrderId.route) }
            Self.record("XeroAccountingContracts2.PurchaseOrders.Update.route", expected: 2) { Benchmark.consume(XeroAccountingContracts2.PurchaseOrders.Update.route) }
            Self.record("XeroAccountingContracts2.PurchaseOrders.GetPurchaseOrderNumber.route", expected: 2) {
                Benchmark.consume(XeroAccountingContracts2.PurchaseOrders.GetPurchaseOrderNumber.route)
            }
            Self.record("XeroAccountingContracts2.Quotes.History.List.route", expected: 3) { Benchmark.consume(XeroAccountingContracts2.Quotes.History.List.route) }
            Self.record("XeroAccountingContracts2.Quotes.History.Create.route", expected: 3) { Benchmark.consume(XeroAccountingContracts2.Quotes.History.Create.route) }
            Self.record("XeroAccountingContracts2.Quotes.Pdf.Get.route", expected: 3) { Benchmark.consume(XeroAccountingContracts2.Quotes.Pdf.Get.route) }
            Self.record("XeroAccountingContracts2.Quotes.Attachments.List.route", expected: 3) { Benchmark.consume(XeroAccountingContracts2.Quotes.Attachments.List.route) }
            Self.record("XeroAccountingContracts2.Quotes.Attachments.GetQuoteIdAttachmentId.route", expected: 3) {
                Benchmark.consume(XeroAccountingContracts2.Quotes.Attachments.GetQuoteIdAttachmentId.route)
            }
            Self.record("XeroAccountingContracts2.Quotes.Attachments.GetQuoteIdFileName.route", expected: 3) {
                Benchmark.consume(XeroAccountingContracts2.Quotes.Attachments.GetQuoteIdFileName.route)
            }
            Self.record("XeroAccountingContracts2.Quotes.Attachments.Update.route", expected: 3) { Benchmark.consume(XeroAccountingContracts2.Quotes.Attachments.Update.route) }
            Self.record("XeroAccountingContracts2.Quotes.Attachments.Create.route", expected: 3) { Benchmark.consume(XeroAccountingContracts2.Quotes.Attachments.Create.route) }
            Self.record("XeroAccountingContracts2.Quotes.List.route", expected: 2) { Benchmark.consume(XeroAccountingContracts2.Quotes.List.route) }
            Self.record("XeroAccountingContracts2.Quotes.UpdateOrCreate.route", expected: 2) { Benchmark.consume(XeroAccountingContracts2.Quotes.UpdateOrCreate.route) }
            Self.record("XeroAccountingContracts2.Quotes.Create.route", expected: 2) { Benchmark.consume(XeroAccountingContracts2.Quotes.Create.route) }
            Self.record("XeroAccountingContracts2.Quotes.Get.route", expected: 2) { Benchmark.consume(XeroAccountingContracts2.Quotes.Get.route) }
            Self.record("XeroAccountingContracts2.Quotes.Update.route", expected: 2) { Benchmark.consume(XeroAccountingContracts2.Quotes.Update.route) }
            Self.record("XeroAccountingContracts2.Receipts.Attachments.List.route", expected: 3) { Benchmark.consume(XeroAccountingContracts2.Receipts.Attachments.List.route) }
            Self.record("XeroAccountingContracts2.Receipts.Attachments.GetReceiptIdAttachmentId.route", expected: 3) {
                Benchmark.consume(XeroAccountingContracts2.Receipts.Attachments.GetReceiptIdAttachmentId.route)
            }
            Self.record("XeroAccountingContracts2.Receipts.Attachments.GetReceiptIdFileName.route", expected: 3) {
                Benchmark.consume(XeroAccountingContracts2.Receipts.Attachments.GetReceiptIdFileName.route)
            }
            Self.record("XeroAccountingContracts2.Receipts.Attachments.Update.route", expected: 3) { Benchmark.consume(XeroAccountingContracts2.Receipts.Attachments.Update.route) }
            Self.record("XeroAccountingContracts2.Receipts.Attachments.Create.route", expected: 3) { Benchmark.consume(XeroAccountingContracts2.Receipts.Attachments.Create.route) }
            Self.record("XeroAccountingContracts2.Receipts.History.List.route", expected: 3) { Benchmark.consume(XeroAccountingContracts2.Receipts.History.List.route) }
            Self.record("XeroAccountingContracts2.Receipts.History.Create.route", expected: 3) { Benchmark.consume(XeroAccountingContracts2.Receipts.History.Create.route) }
            Self.record("XeroAccountingContracts2.Receipts.List.route", expected: 2) { Benchmark.consume(XeroAccountingContracts2.Receipts.List.route) }
            Self.record("XeroAccountingContracts2.Receipts.Create.route", expected: 2) { Benchmark.consume(XeroAccountingContracts2.Receipts.Create.route) }
            Self.record("XeroAccountingContracts2.Receipts.Get.route", expected: 2) { Benchmark.consume(XeroAccountingContracts2.Receipts.Get.route) }
            Self.record("XeroAccountingContracts2.Receipts.Update.route", expected: 2) { Benchmark.consume(XeroAccountingContracts2.Receipts.Update.route) }
            Self.record("XeroAccountingContracts2.RepeatingInvoices.Attachments.List.route", expected: 4) { Benchmark.consume(XeroAccountingContracts2.RepeatingInvoices.Attachments.List.route) }
            Self.record("XeroAccountingContracts2.RepeatingInvoices.Attachments.GetRepeatingInvoiceIdAttachmentId.route", expected: 4) {
                Benchmark.consume(XeroAccountingContracts2.RepeatingInvoices.Attachments.GetRepeatingInvoiceIdAttachmentId.route)
            }
            Self.record("XeroAccountingContracts2.RepeatingInvoices.Attachments.GetRepeatingInvoiceIdFileName.route", expected: 4) {
                Benchmark.consume(XeroAccountingContracts2.RepeatingInvoices.Attachments.GetRepeatingInvoiceIdFileName.route)
            }
            Self.record("XeroAccountingContracts2.RepeatingInvoices.Attachments.Update.route", expected: 4) { Benchmark.consume(XeroAccountingContracts2.RepeatingInvoices.Attachments.Update.route) }
            Self.record("XeroAccountingContracts2.RepeatingInvoices.Attachments.Create.route", expected: 4) { Benchmark.consume(XeroAccountingContracts2.RepeatingInvoices.Attachments.Create.route) }
            Self.record("XeroAccountingContracts2.RepeatingInvoices.History.List.route", expected: 4) { Benchmark.consume(XeroAccountingContracts2.RepeatingInvoices.History.List.route) }
            Self.record("XeroAccountingContracts2.RepeatingInvoices.History.Create.route", expected: 4) { Benchmark.consume(XeroAccountingContracts2.RepeatingInvoices.History.Create.route) }
            Self.record("XeroAccountingContracts2.RepeatingInvoices.List.route", expected: 3) { Benchmark.consume(XeroAccountingContracts2.RepeatingInvoices.List.route) }
            Self.record("XeroAccountingContracts2.RepeatingInvoices.UpdateOrCreate.route", expected: 3) { Benchmark.consume(XeroAccountingContracts2.RepeatingInvoices.UpdateOrCreate.route) }
            Self.record("XeroAccountingContracts2.RepeatingInvoices.Create.route", expected: 3) { Benchmark.consume(XeroAccountingContracts2.RepeatingInvoices.Create.route) }
            Self.record("XeroAccountingContracts2.RepeatingInvoices.Get.route", expected: 3) { Benchmark.consume(XeroAccountingContracts2.RepeatingInvoices.Get.route) }
            Self.record("XeroAccountingContracts2.RepeatingInvoices.Update.route", expected: 3) { Benchmark.consume(XeroAccountingContracts2.RepeatingInvoices.Update.route) }
            Self.record("XeroAccountingContracts2.Reports.TenNinetyNine.Get.route", expected: 2) { Benchmark.consume(XeroAccountingContracts2.Reports.TenNinetyNine.Get.route) }
            Self.record("XeroAccountingContracts2.Reports.AgedPayablesByContact.Get.route", expected: 3) { Benchmark.consume(XeroAccountingContracts2.Reports.AgedPayablesByContact.Get.route) }
            Self.record("XeroAccountingContracts2.Reports.AgedReceivablesByContact.Get.route", expected: 3) { Benchmark.consume(XeroAccountingContracts2.Reports.AgedReceivablesByContact.Get.route) }
            Self.record("XeroAccountingContracts2.Reports.BalanceSheet.Get.route", expected: 2) { Benchmark.consume(XeroAccountingContracts2.Reports.BalanceSheet.Get.route) }
            Self.record("XeroAccountingContracts2.Reports.BankSummary.Get.route", expected: 2) { Benchmark.consume(XeroAccountingContracts2.Reports.BankSummary.Get.route) }
            Self.record("XeroAccountingContracts2.Reports.BudgetSummary.Get.route", expected: 2) { Benchmark.consume(XeroAccountingContracts2.Reports.BudgetSummary.Get.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("XeroAccountingContracts2.Reports.ExecutiveSummary.Get.route", expected: 3) { Benchmark.consume(XeroAccountingContracts2.Reports.ExecutiveSummary.Get.route) }
            Self.record("XeroAccountingContracts2.Reports.ProfitAndLoss.Get.route", expected: 2) { Benchmark.consume(XeroAccountingContracts2.Reports.ProfitAndLoss.Get.route) }
            Self.record("XeroAccountingContracts2.Reports.TrialBalance.Get.route", expected: 2) { Benchmark.consume(XeroAccountingContracts2.Reports.TrialBalance.Get.route) }
            Self.record("XeroAccountingContracts2.Reports.Get.route", expected: 3) { Benchmark.consume(XeroAccountingContracts2.Reports.Get.route) }
            Self.record("XeroAccountingContracts2.Reports.List.route", expected: 2) { Benchmark.consume(XeroAccountingContracts2.Reports.List.route) }
            Self.record("XeroAccountingContracts2.Setup.Create.route", expected: 2) { Benchmark.consume(XeroAccountingContracts2.Setup.Create.route) }
            Self.record("XeroAccountingContracts2.TaxRates.List.route", expected: 2) { Benchmark.consume(XeroAccountingContracts2.TaxRates.List.route) }
            Self.record("XeroAccountingContracts2.TaxRates.Update.route", expected: 2) { Benchmark.consume(XeroAccountingContracts2.TaxRates.Update.route) }
            Self.record("XeroAccountingContracts2.TaxRates.Create.route", expected: 2) { Benchmark.consume(XeroAccountingContracts2.TaxRates.Create.route) }
            Self.record("XeroAccountingContracts2.TaxRates.Get.route", expected: 2) { Benchmark.consume(XeroAccountingContracts2.TaxRates.Get.route) }
            Self.record("XeroAccountingContracts2.TrackingCategories.Options.Create.route", expected: 4) { Benchmark.consume(XeroAccountingContracts2.TrackingCategories.Options.Create.route) }
            Self.record("XeroAccountingContracts2.TrackingCategories.Options.Update.route", expected: 4) { Benchmark.consume(XeroAccountingContracts2.TrackingCategories.Options.Update.route) }
            Self.record("XeroAccountingContracts2.TrackingCategories.Options.Delete.route", expected: 4) { Benchmark.consume(XeroAccountingContracts2.TrackingCategories.Options.Delete.route) }
            Self.record("XeroAccountingContracts2.TrackingCategories.List.route", expected: 3) { Benchmark.consume(XeroAccountingContracts2.TrackingCategories.List.route) }
            Self.record("XeroAccountingContracts2.TrackingCategories.Create.route", expected: 3) { Benchmark.consume(XeroAccountingContracts2.TrackingCategories.Create.route) }
            Self.record("XeroAccountingContracts2.TrackingCategories.Get.route", expected: 3) { Benchmark.consume(XeroAccountingContracts2.TrackingCategories.Get.route) }
            Self.record("XeroAccountingContracts2.TrackingCategories.Update.route", expected: 3) { Benchmark.consume(XeroAccountingContracts2.TrackingCategories.Update.route) }
            Self.record("XeroAccountingContracts2.TrackingCategories.Delete.route", expected: 3) { Benchmark.consume(XeroAccountingContracts2.TrackingCategories.Delete.route) }
            Self.record("XeroAccountingContracts2.Users.List.route", expected: 2) { Benchmark.consume(XeroAccountingContracts2.Users.List.route) }
            Self.record("XeroAccountingContracts2.Users.Get.route", expected: 2) { Benchmark.consume(XeroAccountingContracts2.Users.Get.route) }
        }
    }
#endif
