public import Coder
public import IETF_RFC_9562
public import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct Payment: Sendable {
        package let contract: XeroAccountingContracts.API
        package let paymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path {
    public func payment(_ paymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Accounting.Path.Payment { .init(contract: contract, paymentId: paymentId) }
}

extension Xero.Accounting.Path.Payment {
    public func get() async throws(Xero.Accounting.Failure) -> Xero.Accounting.Payments { try await self.contract.payments.get(paymentId: self.paymentId) }

    public func delete(
        _ headers: XeroAccountingContracts2.Payments.Request.DeleteHeaders,
        _ request: XeroAccountingContracts2.Payments.Request.Delete
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Payments {
        try await self.contract.payments.delete(paymentId: self.paymentId, headers, request)
    }
}
