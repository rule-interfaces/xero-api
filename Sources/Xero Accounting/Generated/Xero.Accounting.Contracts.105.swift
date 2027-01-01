public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path.Overpayment {
    public struct History: Sendable {
        package let contract: XeroAccountingContracts.API
        package let overpaymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path.Overpayment {
    public var history: Xero.Accounting.Path.Overpayment.History { .init(contract: contract, overpaymentId: overpaymentId) }
}

extension Xero.Accounting.Path.Overpayment.History {
    public func list() async throws(Xero.Accounting.Failure) -> Xero.Accounting.HistoryRecords { try await self.contract.overpayments.history.list(overpaymentId: self.overpaymentId) }

    public func create(historyRecords: [Xero.Accounting.HistoryRecord]? = nil, idempotencyKey: String? = nil) async throws(Xero.Accounting.Failure) -> Xero.Accounting.HistoryRecords {
        try await self.contract.overpayments.history.create(
            overpaymentId: self.overpaymentId,
            XeroAccountingContracts2.Overpayments.History.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts2.Overpayments.History.Request.Create(historyRecords: historyRecords)
        )
    }
}
