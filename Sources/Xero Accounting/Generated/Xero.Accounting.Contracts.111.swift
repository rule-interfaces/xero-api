public import Coder
public import IETF_RFC_9562
public import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path.Prepayment {
    public struct History: Sendable {
        package let contract: XeroAccountingContracts.API
        package let prepaymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path.Prepayment {
    public var history: Xero.Accounting.Path.Prepayment.History { .init(contract: contract, prepaymentId: prepaymentId) }
}

extension Xero.Accounting.Path.Prepayment.History {
    public func list() async throws(Xero.Accounting.Failure) -> Xero.Accounting.HistoryRecords { try await self.contract.prepayments.history.list(prepaymentId: self.prepaymentId) }

    public func create(
        _ headers: XeroAccountingContracts2.Prepayments.History.Request.CreateHeaders,
        _ request: XeroAccountingContracts2.Prepayments.History.Request.Create
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.HistoryRecords {
        try await self.contract.prepayments.history.create(prepaymentId: self.prepaymentId, headers, request)
    }
}
