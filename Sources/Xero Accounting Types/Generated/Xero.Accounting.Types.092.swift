import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportWithRow: Hashable, Sendable, JSON.Coded {
        @Named("ReportID")
        public var reportId: String?
        @Named("ReportName")
        public var reportName: String?
        @Named("ReportTitle")
        public var reportTitle: String?
        @Named("ReportType")
        public var reportType: String?
        @Named("ReportTitles")
        public var reportTitles: [String]?
        @Named("ReportDate")
        public var reportDate: String?
        @Named("Rows")
        public var rows: [Xero.Accounting.ReportRows]?
        @Named("UpdatedDateUTC")
        public var updatedDateUtc: String?
        @Named("Fields")
        public var fields: [Xero.Accounting.ReportFields]?

        public init(
            reportId: String? = nil,
            reportName: String? = nil,
            reportTitle: String? = nil,
            reportType: String? = nil,
            reportTitles: [String]? = nil,
            reportDate: String? = nil,
            rows: [Xero.Accounting.ReportRows]? = nil,
            updatedDateUtc: String? = nil,
            fields: [Xero.Accounting.ReportFields]? = nil
        ) {
            self.reportId = reportId
            self.reportName = reportName
            self.reportTitle = reportTitle
            self.reportType = reportType
            self.reportTitles = reportTitles
            self.reportDate = reportDate
            self.rows = rows
            self.updatedDateUtc = updatedDateUtc
            self.fields = fields
        }
    }
}
