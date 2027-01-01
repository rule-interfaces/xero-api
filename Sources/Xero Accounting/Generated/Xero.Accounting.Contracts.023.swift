public import Coder
public import Form
import Form_IETF_RFC_3339
public import IETF_RFC_3339
import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct Overpayments: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path {
    public var overpayments: Xero.Accounting.Path.Overpayments { .init(contract: contract) }
}

extension Xero.Accounting.Path.Overpayments {
    public func list(
        where: String? = nil,
        order: String? = nil,
        page: Int64? = nil,
        unitdp: Int64? = nil,
        pageSize: Int64? = nil,
        references: Xero.Accounting.Joined<String>? = nil,
        ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Overpayments {
        try await self.contract.overpayments.list(
            XeroAccountingContracts2.Overpayments.Request.ListQuery(where: `where`, order: order, page: page, unitdp: unitdp, pageSize: pageSize, references: references),
            XeroAccountingContracts2.Overpayments.Request.ListHeaders(ifModifiedSince: ifModifiedSince)
        )
    }
}
