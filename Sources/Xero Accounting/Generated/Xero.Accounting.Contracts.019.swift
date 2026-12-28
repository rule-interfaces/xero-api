public import Coder
public import IETF_RFC_9562
public import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct LinkedTransactions: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path {
    public var linkedTransactions: Xero.Accounting.Path.LinkedTransactions { .init(contract: contract) }
}

extension Xero.Accounting.Path.LinkedTransactions {
    public func list(
        page: Int64? = nil,
        linkedTransactionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        sourceTransactionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        contactId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        status: String? = nil,
        targetTransactionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.LinkedTransactions {
        try await self.contract.linkedTransactions.list(
            XeroAccountingContracts2.LinkedTransactions.Request.ListQuery(
                page: page,
                linkedTransactionId: linkedTransactionId,
                sourceTransactionId: sourceTransactionId,
                contactId: contactId,
                status: status,
                targetTransactionId: targetTransactionId
            )
        )
    }

    public func create(
        _ headers: XeroAccountingContracts2.LinkedTransactions.Request.CreateHeaders,
        _ request: XeroAccountingContracts2.LinkedTransactions.Request.Create
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.LinkedTransactions {
        try await self.contract.linkedTransactions.create(headers, request)
    }
}
