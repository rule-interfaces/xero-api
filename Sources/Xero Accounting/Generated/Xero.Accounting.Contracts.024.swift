public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Xero_Accounting_Contracts_2

extension Xero.Accounting.Path {
    public struct Payments: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path {
    public var payments: Xero.Accounting.Path.Payments { .init(contract: contract) }
}

extension Xero.Accounting.Path.Payments {
    public func list(
        where: String? = nil,
        order: String? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil,
        ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Payments {
        try await self.contract.payments.list(
            XeroAccountingContracts2.Payments.Request.ListQuery(where: `where`, order: order, page: page, pageSize: pageSize),
            XeroAccountingContracts2.Payments.Request.ListHeaders(ifModifiedSince: ifModifiedSince)
        )
    }

    public func create(
        invoice: Xero.Accounting.Invoice? = nil,
        creditNote: Xero.Accounting.CreditNote? = nil,
        prepayment: Xero.Accounting.Prepayment? = nil,
        overpayment: Xero.Accounting.Overpayment? = nil,
        invoiceNumber: String? = nil,
        creditNoteNumber: String? = nil,
        batchPayment: Xero.Accounting.BatchPayment? = nil,
        account: Xero.Accounting.Account? = nil,
        code: String? = nil,
        date: String? = nil,
        currencyRate: Double? = nil,
        amount: Double? = nil,
        bankAmount: Double? = nil,
        reference: String? = nil,
        isReconciled: Bool? = nil,
        status: XeroAccountingContracts2.Payments.Request.CreateHeaders.Status? = nil,
        paymentType: XeroAccountingContracts2.Payments.Request.CreateHeaders.PaymentType? = nil,
        updatedDateUtc: String? = nil,
        updatedDateUtcString: String? = nil,
        paymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        batchPaymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        bankAccountNumber: String? = nil,
        particulars: String? = nil,
        details: String? = nil,
        hasAccount: Bool? = nil,
        hasValidationErrors: Bool? = nil,
        statusAttributeString: String? = nil,
        validationErrors: [Xero.Accounting.ValidationError]? = nil,
        warnings: [Xero.Accounting.ValidationError]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Payments {
        try await self.contract.payments.create(
            XeroAccountingContracts2.Payments.Request.CreateHeaders2(idempotencyKey: idempotencyKey),
            XeroAccountingContracts2.Payments.Request.CreateHeaders(
                invoice: invoice,
                creditNote: creditNote,
                prepayment: prepayment,
                overpayment: overpayment,
                invoiceNumber: invoiceNumber,
                creditNoteNumber: creditNoteNumber,
                batchPayment: batchPayment,
                account: account,
                code: code,
                date: date,
                currencyRate: currencyRate,
                amount: amount,
                bankAmount: bankAmount,
                reference: reference,
                isReconciled: isReconciled,
                status: status,
                paymentType: paymentType,
                updatedDateUtc: updatedDateUtc,
                updatedDateUtcString: updatedDateUtcString,
                paymentId: paymentId,
                batchPaymentId: batchPaymentId,
                bankAccountNumber: bankAccountNumber,
                particulars: particulars,
                details: details,
                hasAccount: hasAccount,
                hasValidationErrors: hasValidationErrors,
                statusAttributeString: statusAttributeString,
                validationErrors: validationErrors,
                warnings: warnings
            )
        )
    }

    public func create(
        summarizeErrors: Bool? = nil,
        pagination: Xero.Accounting.Pagination? = nil,
        warnings: [Xero.Accounting.ValidationError]? = nil,
        payments: [Xero.Accounting.Payment]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Payments {
        try await self.contract.payments.create(
            XeroAccountingContracts2.Payments.Request.CreateQuery2(summarizeErrors: summarizeErrors),
            XeroAccountingContracts2.Payments.Request.CreateQueryHeaders(idempotencyKey: idempotencyKey),
            XeroAccountingContracts2.Payments.Request.CreateQuery(pagination: pagination, warnings: warnings, payments: payments)
        )
    }
}
