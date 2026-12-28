import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportRows: Hashable, Sendable, JSON.Coded {
        @Named("RowType")
        public var rowType: Xero.Accounting.ReportRows.RowType?
        @Named("Title")
        public var title: String?
        @Named("Cells")
        public var cells: [Xero.Accounting.ReportCell]?
        @Named("Rows")
        public var rows: [Xero.Accounting.ReportRow]?

        public init(rowType: Xero.Accounting.ReportRows.RowType? = nil, title: String? = nil, cells: [Xero.Accounting.ReportCell]? = nil, rows: [Xero.Accounting.ReportRow]? = nil) {
            self.rowType = rowType
            self.title = title
            self.cells = cells
            self.rows = rows
        }
    }
}

extension Xero.Accounting.ReportRows.RowType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Header": .header
            case "Section": .section
            case "Row": .row
            case "SummaryRow": .summaryRow
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .header: "Header"
        case .section: "Section"
        case .row: "Row"
        case .summaryRow: "SummaryRow"
        case .other(let value): value
        }
    }
}

extension Xero.Accounting.ReportRows {
    public enum RowType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case header
        case section
        case row
        case summaryRow
        case other(String)
    }
}
