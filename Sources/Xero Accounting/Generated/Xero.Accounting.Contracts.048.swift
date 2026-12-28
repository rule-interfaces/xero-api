public import Byte
public import Coder
public import IETF_RFC_9562
public import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path.Account {
    public struct FileName: Sendable {
        package let contract: XeroAccountingContracts.API
        package let accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let fileName: String
    }
}

extension Xero.Accounting.Path.Account {
    public func fileName(_ fileName: String) -> Xero.Accounting.Path.Account.FileName { .init(contract: contract, accountId: accountId, fileName: fileName) }
}

extension Xero.Accounting.Path.Account.FileName {
    public func get(contentType: String) async throws(Xero.Accounting.Failure) -> [Byte] {
        try await self.contract.accounts.attachments.get(
            accountId: self.accountId,
            fileName: self.fileName,
            XeroAccountingContracts1.Accounts.Attachments.Request.GetAccountIdFileNameHeaders(contentType: contentType)
        )
    }

    public func update(_ headers: XeroAccountingContracts1.Accounts.Attachments.Request.UpdateHeaders, _ request: [Byte]) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Attachments {
        try await self.contract.accounts.attachments.update(accountId: self.accountId, fileName: self.fileName, headers, request)
    }

    public func create(_ headers: XeroAccountingContracts1.Accounts.Attachments.Request.CreateHeaders, _ request: [Byte]) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Attachments {
        try await self.contract.accounts.attachments.create(accountId: self.accountId, fileName: self.fileName, headers, request)
    }
}
