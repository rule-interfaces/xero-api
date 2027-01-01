public import Coder
public import Form
import Form_IETF_RFC_3339
public import IETF_RFC_3339
import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct Prepayments: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path {
    public var prepayments: Xero.Accounting.Path.Prepayments { .init(contract: contract) }
}

extension Xero.Accounting.Path.Prepayments {
    public func list(
        where: String? = nil,
        order: String? = nil,
        page: Int64? = nil,
        unitdp: Int64? = nil,
        pageSize: Int64? = nil,
        invoiceNumbers: Xero.Accounting.Joined<String>? = nil,
        references: Xero.Accounting.Joined<String>? = nil,
        ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Prepayments {
        try await self.contract.prepayments.list(
            XeroAccountingContracts2.Prepayments.Request.ListQuery(
                where: `where`,
                order: order,
                page: page,
                unitdp: unitdp,
                pageSize: pageSize,
                invoiceNumbers: invoiceNumbers,
                references: references
            ),
            XeroAccountingContracts2.Prepayments.Request.ListHeaders(ifModifiedSince: ifModifiedSince)
        )
    }
}
