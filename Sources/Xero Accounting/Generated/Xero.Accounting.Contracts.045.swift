public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct Account: Sendable {
        package let contract: XeroAccountingContracts.API
        package let accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path {
    public func account(_ accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Accounting.Path.Account { .init(contract: contract, accountId: accountId) }
}

extension Xero.Accounting.Path.Account {
    public func get() async throws(Xero.Accounting.Failure) -> Xero.Accounting.Accounts { try await self.contract.accounts.get(accountId: self.accountId) }

    public func update(accounts: [Xero.Accounting.Account]? = nil, idempotencyKey: String? = nil) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Accounts {
        try await self.contract.accounts.update(
            accountId: self.accountId,
            XeroAccountingContracts1.Accounts.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts1.Accounts.Request.Update(accounts: accounts)
        )
    }

    public func delete() async throws(Xero.Accounting.Failure) -> Xero.Accounting.Accounts { try await self.contract.accounts.delete(accountId: self.accountId) }
}
