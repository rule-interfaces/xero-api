public import Coder
public import IETF_RFC_9562
public import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path.BankTransfer {
    public struct History: Sendable {
        package let contract: XeroAccountingContracts.API
        package let bankTransferId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path.BankTransfer {
    public var history: Xero.Accounting.Path.BankTransfer.History { .init(contract: contract, bankTransferId: bankTransferId) }
}

extension Xero.Accounting.Path.BankTransfer.History {
    public func list() async throws(Xero.Accounting.Failure) -> Xero.Accounting.HistoryRecords { try await self.contract.bankTransfers.history.list(bankTransferId: self.bankTransferId) }

    public func create(
        _ headers: XeroAccountingContracts1.BankTransfers.History.Request.CreateHeaders,
        _ request: XeroAccountingContracts1.BankTransfers.History.Request.Create
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.HistoryRecords {
        try await self.contract.bankTransfers.history.create(bankTransferId: self.bankTransferId, headers, request)
    }
}
