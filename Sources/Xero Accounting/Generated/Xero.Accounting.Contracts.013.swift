public import Coder
public import IETF_RFC_3339
import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct ExpenseClaims: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path {
    public var expenseClaims: Xero.Accounting.Path.ExpenseClaims { .init(contract: contract) }
}

extension Xero.Accounting.Path.ExpenseClaims {
    public func list(
        where: String? = nil,
        order: String? = nil,
        ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.ExpenseClaims {
        try await self.contract.expenseClaims.list(
            XeroAccountingContracts1.ExpenseClaims.Request.ListQuery(where: `where`, order: order),
            XeroAccountingContracts1.ExpenseClaims.Request.ListHeaders(ifModifiedSince: ifModifiedSince)
        )
    }

    public func create(expenseClaims: [Xero.Accounting.ExpenseClaim]? = nil, idempotencyKey: String? = nil) async throws(Xero.Accounting.Failure) -> Xero.Accounting.ExpenseClaims {
        try await self.contract.expenseClaims.create(
            XeroAccountingContracts1.ExpenseClaims.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts1.ExpenseClaims.Request.Create(expenseClaims: expenseClaims)
        )
    }
}
