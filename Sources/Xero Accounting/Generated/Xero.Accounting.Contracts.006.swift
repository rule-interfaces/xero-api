public import Coder
public import IETF_RFC_3339
import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct BankTransfers: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path {
    public var bankTransfers: Xero.Accounting.Path.BankTransfers { .init(contract: contract) }
}

extension Xero.Accounting.Path.BankTransfers {
    public func list(
        where: String? = nil,
        order: String? = nil,
        includeDeleted: Bool? = nil,
        ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.BankTransfers {
        try await self.contract.bankTransfers.list(
            XeroAccountingContracts1.BankTransfers.Request.ListQuery(where: `where`, order: order, includeDeleted: includeDeleted),
            XeroAccountingContracts1.BankTransfers.Request.ListHeaders(ifModifiedSince: ifModifiedSince)
        )
    }

    public func delete(
        summarizeErrors: Bool? = nil,
        bankTransfers: [Xero.Accounting.BankTransferDelete]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.BankTransfers {
        try await self.contract.bankTransfers.delete(
            XeroAccountingContracts1.BankTransfers.Request.DeleteQuery2(summarizeErrors: summarizeErrors),
            XeroAccountingContracts1.BankTransfers.Request.DeleteQueryHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts1.BankTransfers.Request.DeleteQuery(bankTransfers: bankTransfers)
        )
    }

    public func create(bankTransfers: [Xero.Accounting.BankTransfer]? = nil, idempotencyKey: String? = nil) async throws(Xero.Accounting.Failure) -> Xero.Accounting.BankTransfers {
        try await self.contract.bankTransfers.create(
            XeroAccountingContracts1.BankTransfers.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts1.BankTransfers.Request.Create(bankTransfers: bankTransfers)
        )
    }
}
