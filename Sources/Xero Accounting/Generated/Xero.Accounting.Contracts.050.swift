public import Coder
public import IETF_RFC_9562
public import Xero_Accounting_Contracts_1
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

    public func create(
        _ headers: XeroAccountingContracts1.BatchPayments.History.Request.CreateHeaders,
        _ request: XeroAccountingContracts1.BatchPayments.History.Request.Create
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.HistoryRecords {
        try await self.contract.batchPayments.history.create(batchPaymentId: self.batchPaymentId, headers, request)
    }
}
