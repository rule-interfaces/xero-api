public import Coder
public import IETF_RFC_3339
import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct Journals: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path {
    public var journals: Xero.Accounting.Path.Journals { .init(contract: contract) }
}

extension Xero.Accounting.Path.Journals {
    public func list(
        offset: Int64? = nil,
        paymentsOnly: Bool? = nil,
        ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Journals {
        try await self.contract.journals.list(
            XeroAccountingContracts2.Journals.Request.ListQuery(offset: offset, paymentsOnly: paymentsOnly),
            XeroAccountingContracts2.Journals.Request.ListHeaders(ifModifiedSince: ifModifiedSince)
        )
    }
}
