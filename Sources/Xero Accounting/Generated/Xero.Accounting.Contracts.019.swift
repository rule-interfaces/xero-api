public import Coder
public import IETF_RFC_9562
public import Xero_Accounting_Contracts_2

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
        sourceTransactionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        sourceLineItemId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        contactId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        targetTransactionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        targetLineItemId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        linkedTransactionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        status: XeroAccountingContracts2.LinkedTransactions.Request.Create.Status? = nil,
        type: String? = nil,
        updatedDateUtc: String? = nil,
        sourceTransactionTypeCode: XeroAccountingContracts2.LinkedTransactions.Request.Create.SourceTransactionTypeCode? = nil,
        validationErrors: [Xero.Accounting.ValidationError]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.LinkedTransactions {
        try await self.contract.linkedTransactions.create(
            XeroAccountingContracts2.LinkedTransactions.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts2.LinkedTransactions.Request.Create(
                sourceTransactionId: sourceTransactionId,
                sourceLineItemId: sourceLineItemId,
                contactId: contactId,
                targetTransactionId: targetTransactionId,
                targetLineItemId: targetLineItemId,
                linkedTransactionId: linkedTransactionId,
                status: status,
                type: type,
                updatedDateUtc: updatedDateUtc,
                sourceTransactionTypeCode: sourceTransactionTypeCode,
                validationErrors: validationErrors
            )
        )
    }
}
