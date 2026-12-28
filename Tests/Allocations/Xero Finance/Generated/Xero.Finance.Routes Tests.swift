#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Xero_Finance

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("XeroFinanceContracts.API.CashValidation.List.route", expected: 2) { Benchmark.consume(XeroFinanceContracts.API.CashValidation.List.route) }
            Self.record("XeroFinanceContracts.API.FinancialStatements.BalanceSheet.Get.route", expected: 3) { Benchmark.consume(XeroFinanceContracts.API.FinancialStatements.BalanceSheet.Get.route) }
            Self.record("XeroFinanceContracts.API.FinancialStatements.Cashflow.Get.route", expected: 3) { Benchmark.consume(XeroFinanceContracts.API.FinancialStatements.Cashflow.Get.route) }
            Self.record("XeroFinanceContracts.API.FinancialStatements.ProfitAndLoss.Get.route", expected: 3) {
                Benchmark.consume(XeroFinanceContracts.API.FinancialStatements.ProfitAndLoss.Get.route)
            }
            Self.record("XeroFinanceContracts.API.FinancialStatements.TrialBalance.Get.route", expected: 3) { Benchmark.consume(XeroFinanceContracts.API.FinancialStatements.TrialBalance.Get.route) }
            Self.record("XeroFinanceContracts.API.FinancialStatements.Contacts.Revenue.Get.route", expected: 3) {
                Benchmark.consume(XeroFinanceContracts.API.FinancialStatements.Contacts.Revenue.Get.route)
            }
            Self.record("XeroFinanceContracts.API.FinancialStatements.Contacts.Expense.Get.route", expected: 3) {
                Benchmark.consume(XeroFinanceContracts.API.FinancialStatements.Contacts.Expense.Get.route)
            }
            Self.record("XeroFinanceContracts.API.BankStatementsPlus.Statements.List.route", expected: 3) { Benchmark.consume(XeroFinanceContracts.API.BankStatementsPlus.Statements.List.route) }
        }
    }
#endif
