public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path.BatchPayment {
    public struct History: Sendable {
        package let contract: XeroAccountingContracts.API
        package let batchPaymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path.BatchPayment {
    public var history: Xero.Accounting.Path.BatchPayment.History { .init(contract: contract, batchPaymentId: batchPaymentId) }
}

extension Xero.Accounting.Path.BatchPayment.History {
    public func list() async throws(Xero.Accounting.Failure) -> Xero.Accounting.HistoryRecords { try await self.contract.batchPayments.history.list(batchPaymentId: self.batchPaymentId) }

    public func create(historyRecords: [Xero.Accounting.HistoryRecord]? = nil, idempotencyKey: String? = nil) async throws(Xero.Accounting.Failure) -> Xero.Accounting.HistoryRecords {
        try await self.contract.batchPayments.history.create(
            batchPaymentId: self.batchPaymentId,
            XeroAccountingContracts1.BatchPayments.History.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts1.BatchPayments.History.Request.Create(historyRecords: historyRecords)
        )
    }
}
