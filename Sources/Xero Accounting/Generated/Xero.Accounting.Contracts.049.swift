public import Coder
public import IETF_RFC_9562
public import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct BatchPayment: Sendable {
        package let contract: XeroAccountingContracts.API
        package let batchPaymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path {
    public func batchPayment(_ batchPaymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Accounting.Path.BatchPayment { .init(contract: contract, batchPaymentId: batchPaymentId) }
}

extension Xero.Accounting.Path.BatchPayment {
    public func get() async throws(Xero.Accounting.Failure) -> Xero.Accounting.BatchPayments { try await self.contract.batchPayments.get(batchPaymentId: self.batchPaymentId) }

    public func delete(
        _ headers: XeroAccountingContracts1.BatchPayments.Request.DeleteBatchPaymentIdHeaders,
        _ request: XeroAccountingContracts1.BatchPayments.Request.DeleteBatchPaymentId
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.BatchPayments {
        try await self.contract.batchPayments.delete(batchPaymentId: self.batchPaymentId, headers, request)
    }
}
