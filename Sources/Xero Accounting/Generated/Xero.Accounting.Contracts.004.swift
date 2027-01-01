public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct BatchPayments: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path {
    public var batchPayments: Xero.Accounting.Path.BatchPayments { .init(contract: contract) }
}

extension Xero.Accounting.Path.BatchPayments {
    public func list(
        where: String? = nil,
        order: String? = nil,
        ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.BatchPayments {
        try await self.contract.batchPayments.list(
            XeroAccountingContracts1.BatchPayments.Request.ListQuery(where: `where`, order: order),
            XeroAccountingContracts1.BatchPayments.Request.ListHeaders(ifModifiedSince: ifModifiedSince)
        )
    }

    public func delete(batchPaymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, status: String, idempotencyKey: String? = nil) async throws(Xero.Accounting.Failure) -> Xero.Accounting.BatchPayments {
        try await self.contract.batchPayments.delete(
            XeroAccountingContracts1.BatchPayments.Request.DeleteHeaders2(idempotencyKey: idempotencyKey),
            XeroAccountingContracts1.BatchPayments.Request.DeleteHeaders(batchPaymentId: batchPaymentId, status: status)
        )
    }

    public func create(
        summarizeErrors: Bool? = nil,
        batchPayments: [Xero.Accounting.BatchPayment]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.BatchPayments {
        try await self.contract.batchPayments.create(
            XeroAccountingContracts1.BatchPayments.Request.CreateQuery(summarizeErrors: summarizeErrors),
            XeroAccountingContracts1.BatchPayments.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts1.BatchPayments.Request.Create(batchPayments: batchPayments)
        )
    }
}
