import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Report: Hashable, Sendable, JSON.Coded {
        @Named("ReportName")
        public var reportName: String?
        @Named("ReportType")
        public var reportType: String?
        @Named("ReportTitle")
        public var reportTitle: String?
        @Named("ReportDate")
        public var reportDate: String?
        @Named("UpdatedDateUTC")
        public var updatedDateUtc: String?
        @Named("Contacts")
        public var contacts: [Xero.Accounting.TenNinetyNineContact]?

        public init(
            reportName: String? = nil,
            reportType: String? = nil,
            reportTitle: String? = nil,
            reportDate: String? = nil,
            updatedDateUtc: String? = nil,
            contacts: [Xero.Accounting.TenNinetyNineContact]? = nil
        ) {
            self.reportName = reportName
            self.reportType = reportType
            self.reportTitle = reportTitle
            self.reportDate = reportDate
            self.updatedDateUtc = updatedDateUtc
            self.contacts = contacts
        }
    }
}
