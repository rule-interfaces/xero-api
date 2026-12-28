public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path.Reports {
    public struct AgedReceivablesByContact: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path.Reports {
    public var agedReceivablesByContact: Xero.Accounting.Path.Reports.AgedReceivablesByContact { .init(contract: contract) }
}

extension Xero.Accounting.Path.Reports.AgedReceivablesByContact {
    public func get(
        contactId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        fromDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        toDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.ReportWithRows {
        try await self.contract.reports.agedReceivablesByContact.get(
            XeroAccountingContracts2.Reports.AgedReceivablesByContact.Request.GetQuery(contactId: contactId, date: date, fromDate: fromDate, toDate: toDate)
        )
    }
}
