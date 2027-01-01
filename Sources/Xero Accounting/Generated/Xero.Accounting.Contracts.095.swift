public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct LinkedTransaction: Sendable {
        package let contract: XeroAccountingContracts.API
        package let linkedTransactionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path {
    public func linkedTransaction(_ linkedTransactionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Accounting.Path.LinkedTransaction {
        .init(contract: contract, linkedTransactionId: linkedTransactionId)
    }
}

extension Xero.Accounting.Path.LinkedTransaction {
    public func get() async throws(Xero.Accounting.Failure) -> Xero.Accounting.LinkedTransactions { try await self.contract.linkedTransactions.get(linkedTransactionId: self.linkedTransactionId) }

    public func update(linkedTransactions: [Xero.Accounting.LinkedTransaction]? = nil, idempotencyKey: String? = nil) async throws(Xero.Accounting.Failure) -> Xero.Accounting.LinkedTransactions {
        try await self.contract.linkedTransactions.update(
            linkedTransactionId: self.linkedTransactionId,
            XeroAccountingContracts2.LinkedTransactions.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts2.LinkedTransactions.Request.Update(linkedTransactions: linkedTransactions)
        )
    }

    public func delete() async throws(Xero.Accounting.Failure) { try await self.contract.linkedTransactions.delete(linkedTransactionId: self.linkedTransactionId) }
}
