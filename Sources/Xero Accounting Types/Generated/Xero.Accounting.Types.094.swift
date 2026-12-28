import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImportSummary: Hashable, Sendable, JSON.Coded {
        @Named("Accounts")
        public var accounts: Xero.Accounting.ImportSummaryAccounts?
        @Named("Organisation")
        public var organisation: Xero.Accounting.ImportSummaryOrganisation?

        public init(accounts: Xero.Accounting.ImportSummaryAccounts? = nil, organisation: Xero.Accounting.ImportSummaryOrganisation? = nil) {
            self.accounts = accounts
            self.organisation = organisation
        }
    }
}
