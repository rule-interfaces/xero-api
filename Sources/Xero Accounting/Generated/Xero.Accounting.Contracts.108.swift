public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path.Payment {
    public struct History: Sendable {
        package let contract: XeroAccountingContracts.API
        package let paymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path.Payment {
    public var history: Xero.Accounting.Path.Payment.History { .init(contract: contract, paymentId: paymentId) }
}

extension Xero.Accounting.Path.Payment.History {
    public func list() async throws(Xero.Accounting.Failure) -> Xero.Accounting.HistoryRecords { try await self.contract.payments.history.list(paymentId: self.paymentId) }

    public func create(historyRecords: [Xero.Accounting.HistoryRecord]? = nil, idempotencyKey: String? = nil) async throws(Xero.Accounting.Failure) -> Xero.Accounting.HistoryRecords {
        try await self.contract.payments.history.create(
            paymentId: self.paymentId,
            XeroAccountingContracts2.Payments.History.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts2.Payments.History.Request.Create(historyRecords: historyRecords)
        )
    }
}
