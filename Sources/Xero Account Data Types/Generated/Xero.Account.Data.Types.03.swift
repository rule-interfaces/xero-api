import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Account.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountTransactionsResponse: Hashable, Sendable, JSON.Coded {
        @Named("currencyCode")
        public var currencyCode: String
        @Named("maxJournalNumber")
        public var maxJournalNumber: Int64
        public var lines: [Xero.Account.Data.AccountTransactionLine]
        public var pagination: Xero.Account.Data.AccountTransactionsResponse.Pagination?

        public init(currencyCode: String, maxJournalNumber: Int64, lines: [Xero.Account.Data.AccountTransactionLine], pagination: Xero.Account.Data.AccountTransactionsResponse.Pagination? = nil) {
            self.currencyCode = currencyCode
            self.maxJournalNumber = maxJournalNumber
            self.lines = lines
            self.pagination = pagination
        }
    }
}

extension Xero.Account.Data.AccountTransactionsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        @Named("pageSize")
        public var pageSize: Int32
        @Named("nextToken")
        public var nextToken: String

        public init(pageSize: Int32, nextToken: String) {
            self.pageSize = pageSize
            self.nextToken = nextToken
        }
    }
}
