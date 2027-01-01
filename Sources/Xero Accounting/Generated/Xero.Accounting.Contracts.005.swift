public import Coder
public import Form
import Form_IETF_RFC_3339
public import IETF_RFC_3339
import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct BankTransactions: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path {
    public var bankTransactions: Xero.Accounting.Path.BankTransactions { .init(contract: contract) }
}

extension Xero.Accounting.Path.BankTransactions {
    public func list(
        where: String? = nil,
        order: String? = nil,
        page: Int64? = nil,
        unitdp: Int64? = nil,
        pageSize: Int64? = nil,
        references: Xero.Accounting.Joined<String>? = nil,
        ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.BankTransactions {
        try await self.contract.bankTransactions.list(
            XeroAccountingContracts1.BankTransactions.Request.ListQuery(where: `where`, order: order, page: page, unitdp: unitdp, pageSize: pageSize, references: references),
            XeroAccountingContracts1.BankTransactions.Request.ListHeaders(ifModifiedSince: ifModifiedSince)
        )
    }

    public func updateOrCreate(
        summarizeErrors: Bool? = nil,
        unitdp: Int64? = nil,
        pagination: Xero.Accounting.Pagination? = nil,
        warnings: [Xero.Accounting.ValidationError]? = nil,
        bankTransactions: [Xero.Accounting.BankTransaction]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.BankTransactions {
        try await self.contract.bankTransactions.updateOrCreate(
            XeroAccountingContracts1.BankTransactions.Request.UpdateOrCreateQuery(summarizeErrors: summarizeErrors, unitdp: unitdp),
            XeroAccountingContracts1.BankTransactions.Request.UpdateOrCreateHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts1.BankTransactions.Request.UpdateOrCreate(pagination: pagination, warnings: warnings, bankTransactions: bankTransactions)
        )
    }

    public func create(
        summarizeErrors: Bool? = nil,
        unitdp: Int64? = nil,
        pagination: Xero.Accounting.Pagination? = nil,
        warnings: [Xero.Accounting.ValidationError]? = nil,
        bankTransactions: [Xero.Accounting.BankTransaction]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.BankTransactions {
        try await self.contract.bankTransactions.create(
            XeroAccountingContracts1.BankTransactions.Request.CreateQuery(summarizeErrors: summarizeErrors, unitdp: unitdp),
            XeroAccountingContracts1.BankTransactions.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts1.BankTransactions.Request.Create(pagination: pagination, warnings: warnings, bankTransactions: bankTransactions)
        )
    }
}
