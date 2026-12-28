public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Xero_Account_Data_Types

extension Xero.Account.Data.Path {
    public struct AccountTransactions: Sendable {
        package let contract: XeroAccountDataContracts.API
    }
}

extension Xero.Account.Data.Path {
    public var accountTransactions: Xero.Account.Data.Path.AccountTransactions { .init(contract: contract) }
}

extension Xero.Account.Data.Path.AccountTransactions {
    public func list(
        accountingBasis: XeroAccountDataContracts.API.AccountTransactions.Request.ListQuery.AccountingBasis? = nil,
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        accountIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        class: [XeroAccountDataContracts.API.AccountTransactions.Request.ListQuery.Class]? = nil,
        type: [String]? = nil,
        systemAccountCodes: [String]? = nil,
        include: [String]? = nil,
        maxJournalNumber: Int64? = nil,
        token: String? = nil
    ) async throws(Xero.Account.Data.Failure) -> Xero.Account.Data.AccountTransactionsResponse {
        try await self.contract.accountTransactions.list(
            XeroAccountDataContracts.API.AccountTransactions.Request.ListQuery(
                accountingBasis: accountingBasis,
                startDate: startDate,
                endDate: endDate,
                accountIds: accountIds,
                class: `class`,
                type: type,
                systemAccountCodes: systemAccountCodes,
                include: include,
                maxJournalNumber: maxJournalNumber,
                token: token
            )
        )
    }
}
