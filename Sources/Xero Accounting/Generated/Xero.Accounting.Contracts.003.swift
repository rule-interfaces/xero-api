public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Xero_Accounting_Contracts_1

extension Xero.Accounting.Path {
    public struct Accounts: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path {
    public var accounts: Xero.Accounting.Path.Accounts { .init(contract: contract) }
}

extension Xero.Accounting.Path.Accounts {
    public func list(
        where: String? = nil,
        order: String? = nil,
        ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Accounts {
        try await self.contract.accounts.list(
            XeroAccountingContracts1.Accounts.Request.ListQuery(where: `where`, order: order),
            XeroAccountingContracts1.Accounts.Request.ListHeaders(ifModifiedSince: ifModifiedSince)
        )
    }

    public func create(
        code: String? = nil,
        name: String? = nil,
        accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        type: XeroAccountingContracts1.Accounts.Request.Create.TypeValue? = nil,
        bankAccountNumber: String? = nil,
        status: XeroAccountingContracts1.Accounts.Request.Create.Status? = nil,
        description: String? = nil,
        bankAccountType: XeroAccountingContracts1.Accounts.Request.Create.BankAccountType? = nil,
        currencyCode: XeroAccountingContracts1.Accounts.Request.Create.CurrencyCode? = nil,
        taxType: String? = nil,
        enablePaymentsToAccount: Bool? = nil,
        showInExpenseClaims: Bool? = nil,
        class: XeroAccountingContracts1.Accounts.Request.Create.Class? = nil,
        systemAccount: XeroAccountingContracts1.Accounts.Request.Create.SystemAccount? = nil,
        reportingCode: String? = nil,
        reportingCodeName: String? = nil,
        hasAttachments: Bool? = nil,
        updatedDateUtc: String? = nil,
        createdDateUtc: String? = nil,
        addToWatchlist: Bool? = nil,
        validationErrors: [Xero.Accounting.ValidationError]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Accounts {
        try await self.contract.accounts.create(
            XeroAccountingContracts1.Accounts.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts1.Accounts.Request.Create(
                code: code,
                name: name,
                accountId: accountId,
                type: type,
                bankAccountNumber: bankAccountNumber,
                status: status,
                description: description,
                bankAccountType: bankAccountType,
                currencyCode: currencyCode,
                taxType: taxType,
                enablePaymentsToAccount: enablePaymentsToAccount,
                showInExpenseClaims: showInExpenseClaims,
                class: `class`,
                systemAccount: systemAccount,
                reportingCode: reportingCode,
                reportingCodeName: reportingCodeName,
                hasAttachments: hasAttachments,
                updatedDateUtc: updatedDateUtc,
                createdDateUtc: createdDateUtc,
                addToWatchlist: addToWatchlist,
                validationErrors: validationErrors
            )
        )
    }
}
